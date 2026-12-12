///
///  Copyright © 2018-2026 PSPDFKit GmbH. All rights reserved.
///
///  THIS SOURCE CODE AND ANY ACCOMPANYING DOCUMENTATION ARE PROTECTED BY INTERNATIONAL COPYRIGHT LAW
///  AND MAY NOT BE RESOLD OR REDISTRIBUTED. USAGE IS BOUND TO THE PSPDFKIT LICENSE AGREEMENT.
///  UNAUTHORIZED REPRODUCTION OR DISTRIBUTION IS SUBJECT TO CIVIL AND CRIMINAL PENALTIES.
///  This notice may not be removed from this file.
///

import 'dart:io';

import 'package:code_assets/code_assets.dart';
import 'package:hooks/hooks.dart';
import 'package:logging/logging.dart';
import 'package:native_toolchain_c/src/cbuilder/compiler_resolver.dart';

const objCFlags = ['-x', 'objective-c', '-fobjc-arc'];
const objCxxFlags = ['-x', 'objective-c++', '-fobjc-arc'];

// Distinct from the CocoaPods framework (`nutrient_flutter_ios.framework`):
// Flutter embeds a bundled dylib as a framework named after the file, so the
// same name made one framework overwrite the other in incremental builds.
const assetName = 'nutrient_flutter_ios_ffi.dylib';

final logger = Logger('')
  ..level = Level.INFO
  ..onRecord.listen((record) {
    print('${record.level.name}: ${record.time}: ${record.message}');
  });

void main(List<String> args) async {
  await build(args, (input, output) async {
    if (!input.config.buildCodeAssets) {
      return;
    }

    final codeConfig = input.config.code;
    final os = codeConfig.targetOS;
    if (os != OS.iOS) {
      // Only iOS is supported for this plugin.
      return;
    }

    if (codeConfig.linkModePreference == LinkModePreference.static) {
      throw UnsupportedError('LinkModePreference.static is not supported.');
    }

    final packageName = input.packageName;
    final assetPath = input.outputDirectory.resolve(assetName);
    // The Objective-C sources live outside the Swift package and the podspec's
    // source_files, so only this hook compiles them.
    final classesDir = Directory.fromUri(input.packageRoot.resolve('ios/ffi/'));
    final target = toTargetTriple(codeConfig);

    // Collect all .m/.mm files from ios/ffi/ to compile into the dylib.
    // Swift files are compiled by CocoaPods or Swift Package Manager; the
    // Objective-C code looks their classes up by name at run time.
    final mFiles = <String>[];
    final mmFiles = <String>[];
    final hFiles = <String>[];
    for (final file in classesDir.listSync(recursive: true)) {
      if (file is File) {
        final path = file.path;
        if (path.endsWith('.m')) mFiles.add(path);
        if (path.endsWith('.mm')) mmFiles.add(path);
        if (path.endsWith('.h')) hFiles.add(path);
      }
    }

    final sysroot = sdkPath(codeConfig);
    final minVersion = minOSVersion(codeConfig);

    // The Nutrient xcframeworks the app's CocoaPods or Swift Package Manager
    // integration downloaded. At runtime PSPDFKit symbols resolve through the
    // frameworks embedded in the app.
    final sdk = codeConfig.iOS.targetSdk == IOSSdk.iPhoneOS
        ? 'ios-arm64'
        : 'ios-arm64_x86_64-simulator';
    final pinnedVersion = _pinnedSDKVersion(input.packageRoot);
    final skipped = <String>[];
    final frameworks = _findNutrientXCFrameworks(
      input.outputDirectory,
      pinnedVersion,
      skipped,
    );
    if (frameworks == null) {
      throw Exception(
        'Cannot locate Nutrient iOS SDK $pinnedVersion (PSPDFKit.xcframework). '
        'With CocoaPods, run `pod install` in the app\'s ios/ directory. '
        'With Swift Package Manager, build the app once with `flutter build ios` '
        'or `flutter run`, or resolve its packages in Xcode (File > Packages > '
        'Resolve Package Versions).'
        '${skipped.isEmpty ? '' : ' Skipped other SDK versions: ${skipped.join(', ')}.'}',
      );
    }
    logger.info('Using Nutrient xcframeworks from ${frameworks.source}');
    // Rerun this hook when the SDK it compiled against changes.
    output.dependencies.add(
      Uri.file(
        '${frameworks.pspdfkit}/ios-arm64/PSPDFKit.framework/Info.plist',
      ),
    );
    final pspdfkitFramework = '${frameworks.pspdfkit}/$sdk';
    final pspdfkitUIFramework = '${frameworks.pspdfkitUI}/$sdk';
    final instantFramework = '${frameworks.instant}/$sdk';

    final baseFlags = <String>[
      '-isysroot',
      sysroot,
      '-target',
      target,
      minVersion,
      '-I',
      classesDir.path,
      '-F',
      pspdfkitFramework,
      '-F',
      pspdfkitUIFramework,
      '-F',
      instantFramework,
      '-I',
      '$pspdfkitFramework/PSPDFKit.framework/Headers',
      '-I',
      '$pspdfkitUIFramework/PSPDFKitUI.framework/Headers',
      '-I',
      '$instantFramework/Instant.framework/Headers',
    ];
    final mFlags = [...baseFlags, ...objCFlags];
    final mmFlags = [...baseFlags, ...objCxxFlags];
    // Link the frameworks the bindings look symbols up in. Dart resolves every
    // `@Native` of this package, SDK globals such as
    // `PSPDFAnnotationsAddedNotification` included, through this dylib, and a
    // lookup only reaches the frameworks the dylib depends on. The
    // `@executable_path/Frameworks` rpath finds the embedded Nutrient
    // frameworks; the Swift plugin classes are looked up by name.
    //
    // Lookups also reach what these frameworks depend on, PSPDFKitUI's system
    // frameworks included. Against the 26.11 SDK this resolves every binding
    // the old CocoaPods framework did, and more. If bindings regenerated
    // against a new SDK pull in globals from another framework, add it here.
    final linkFlags = [
      ...baseFlags,
      for (final framework in [
        'PSPDFKit',
        'PSPDFKitUI',
        'Instant',
        'UIKit',
        'Foundation',
      ]) ...['-framework', framework],
      '-Wl,-rpath,@executable_path/Frameworks',
    ];

    final builder = await Builder.create(input, input.packageRoot.toFilePath());

    final objectFiles = await Future.wait(<Future<String>>[
      for (final src in mFiles) builder.buildObject(src, mFlags),
      for (final src in mmFiles) builder.buildObject(src, mmFlags),
    ]);
    await builder.linkLib(objectFiles, assetPath.toFilePath(), linkFlags);

    output.dependencies.addAll(mFiles.map(Uri.file));
    output.dependencies.addAll(mmFiles.map(Uri.file));
    output.dependencies.addAll(hFiles.map(Uri.file));

    output.assets.code.add(
      CodeAsset(
        package: packageName,
        name: assetName,
        file: assetPath,
        linkMode: DynamicLoadingBundled(),
      ),
    );
  });
}

class Builder {
  final String _comp;
  final String _rootDir;
  final Uri _tempOutDir;
  Builder._(this._comp, this._rootDir, this._tempOutDir);

  static Future<Builder> create(BuildInput input, String rootDir) async {
    final resolver = CompilerResolver(
      codeConfig: input.config.code,
      logger: logger,
    );
    return Builder._(
      (await resolver.resolveCompiler()).uri.toFilePath(),
      rootDir,
      input.outputDirectory.resolve('obj/'),
    );
  }

  Future<String> buildObject(String input, List<String> flags) async {
    assert(input.startsWith(_rootDir));
    final relativeInput = input.substring(_rootDir.length);
    final output = '${_tempOutDir.resolve(relativeInput).toFilePath()}.o';
    File(output).parent.createSync(recursive: true);
    await _compile([...flags, '-c', input, '-fpic'], output);
    return output;
  }

  Future<void> linkLib(
    List<String> objects,
    String output,
    List<String> flags,
  ) => _compile([
    '-shared',
    '-Wl,-encryptable',
    '-undefined',
    'dynamic_lookup',
    ...flags,
    ...objects,
  ], output);

  Future<void> _compile(List<String> flags, String output) async {
    final args = [...flags, '-o', output];
    logger.info('Running: $_comp ${args.join(" ")}');
    final proc = await Process.run(_comp, args);
    logger.info(proc.stdout);
    logger.info(proc.stderr);
    if (proc.exitCode != 0) {
      exitCode = proc.exitCode;
      throw Exception('Command failed: $_comp ${args.join(" ")}');
    }
    logger.info('Generated $output');
  }
}

typedef _NutrientXCFrameworks = ({
  String source,
  String pspdfkit,
  String pspdfkitUI,
  String instant,
});

/// The Nutrient iOS SDK version `Package.swift` pins, such as `27.1.0`.
String _pinnedSDKVersion(Uri packageRoot) {
  final manifest = File.fromUri(
    packageRoot.resolve('ios/nutrient_flutter_ios/Package.swift'),
  );
  final match = RegExp(
    r'PSPDFKit-SP",\s*exact:\s*"([^"]+)"',
  ).firstMatch(manifest.readAsStringSync());
  if (match == null) {
    throw Exception('Cannot read the PSPDFKit-SP pin from ${manifest.path}.');
  }
  return match.group(1)!;
}

/// Walks up from [outputDirectory] (inside the app's .dart_tool/hooks_runner/…)
/// to the app, then returns the Nutrient xcframeworks its iOS build downloaded.
///
/// CocoaPods puts them in `ios/Pods/`. With Swift Package Manager, Xcode
/// downloads the binary targets of PSPDFKit-SP and Instant-SP into the
/// `artifacts/` folder of the packages it resolved: `build/ios/SourcePackages/`
/// when the Flutter tool runs the build, and the workspace's DerivedData folder
/// when Xcode builds on its own. Those can hold an older SDK, so they only count
/// if they match [pinnedVersion]; the others are added to [skipped]. The Pods
/// aren't checked, because CI's local SDK lane points the Podfile at a
/// pre-release SDK. Returns null if nothing is found.
_NutrientXCFrameworks? _findNutrientXCFrameworks(
  Uri outputDirectory,
  String pinnedVersion,
  List<String> skipped,
) {
  _NutrientXCFrameworks? fromArtifacts(String artifacts) {
    final pspdfkit = '$artifacts/pspdfkit-sp/PSPDFKit/PSPDFKit.xcframework';
    if (!Directory(pspdfkit).existsSync()) return null;
    final version = _frameworkVersion(pspdfkit);
    if (version != pinnedVersion) {
      skipped.add('${version ?? 'unknown'} in $artifacts');
      return null;
    }
    return (
      source: artifacts,
      pspdfkit: pspdfkit,
      pspdfkitUI: '$artifacts/pspdfkit-sp/PSPDFKitUI/PSPDFKitUI.xcframework',
      instant: '$artifacts/instant-sp/Instant/Instant.xcframework',
    );
  }

  var dir = Directory.fromUri(outputDirectory);
  while (true) {
    final parent = dir.parent;
    if (parent.path == dir.path) break; // filesystem root
    final app = parent.path;

    final pods = '$app/ios/Pods';
    if (Directory('$pods/PSPDFKit/PSPDFKit.xcframework').existsSync()) {
      return (
        source: pods,
        pspdfkit: '$pods/PSPDFKit/PSPDFKit.xcframework',
        pspdfkitUI: '$pods/PSPDFKit/PSPDFKitUI.xcframework',
        instant: '$pods/Instant/Instant.xcframework',
      );
    }

    final flutterTool = fromArtifacts(
      '$app/build/ios/SourcePackages/artifacts',
    );
    if (flutterTool != null) return flutterTool;

    final workspace = '$app/ios/Runner.xcworkspace';
    if (Directory(workspace).existsSync()) {
      for (final derivedData in _derivedDataFolders(workspace)) {
        final xcode = fromArtifacts('$derivedData/SourcePackages/artifacts');
        if (xcode != null) return xcode;
      }
    }

    dir = parent;
  }
  return null;
}

/// The folders in Xcode's default DerivedData location that belong to
/// [workspace], most recently used first.
List<String> _derivedDataFolders(String workspace) {
  final home = Platform.environment['HOME'];
  if (home == null) return const [];
  final root = Directory('$home/Library/Developer/Xcode/DerivedData');
  if (!root.existsSync()) return const [];
  final target = Directory(workspace).resolveSymbolicLinksSync();
  final matches = <(String, DateTime)>[];
  for (final folder in root.listSync().whereType<Directory>()) {
    final info = File('${folder.path}/info.plist');
    if (!info.existsSync()) continue;
    final path = _plistValue(info.path, 'WorkspacePath');
    if (path == null || !Directory(path).existsSync()) continue;
    if (Directory(path).resolveSymbolicLinksSync() != target) continue;
    matches.add((folder.path, info.statSync().modified));
  }
  matches.sort((a, b) => b.$2.compareTo(a.$2));
  return [for (final (path, _) in matches) path];
}

String? _frameworkVersion(String xcframework) => _plistValue(
  '$xcframework/ios-arm64/PSPDFKit.framework/Info.plist',
  'CFBundleShortVersionString',
);

String? _plistValue(String plist, String key) {
  final result = Process.runSync('plutil', ['-extract', key, 'raw', plist]);
  if (result.exitCode != 0) return null;
  return (result.stdout as String).trim();
}

String sdkPath(CodeConfig codeConfig) {
  final String target;
  if (codeConfig.iOS.targetSdk == IOSSdk.iPhoneOS) {
    target = 'iphoneos';
  } else {
    target = 'iphonesimulator';
  }
  return firstLineOfStdout('xcrun', ['--show-sdk-path', '--sdk', target]);
}

String firstLineOfStdout(String cmd, List<String> args) {
  final result = Process.runSync(cmd, args);
  if (result.exitCode != 0) {
    throw Exception(
      'Command "$cmd ${args.join(" ")}" failed with exit code '
      '${result.exitCode}: ${result.stderr}',
    );
  }
  return (result.stdout as String)
      .split('\n')
      .where((line) => line.isNotEmpty)
      .first;
}

String minOSVersion(CodeConfig codeConfig) {
  final targetVersion = codeConfig.iOS.targetVersion;
  return '-mios-version-min=$targetVersion';
}

String toTargetTriple(CodeConfig codeConfig) {
  final architecture = codeConfig.targetArchitecture;
  return appleClangIosTargetFlags[architecture]![codeConfig.iOS.targetSdk]!;
}

const appleClangIosTargetFlags = {
  Architecture.arm64: {
    IOSSdk.iPhoneOS: 'arm64-apple-ios',
    IOSSdk.iPhoneSimulator: 'arm64-apple-ios-simulator',
  },
  Architecture.x64: {IOSSdk.iPhoneSimulator: 'x86_64-apple-ios-simulator'},
};
