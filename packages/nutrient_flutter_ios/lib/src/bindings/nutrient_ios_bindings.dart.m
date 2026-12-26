#include <stdint.h>
#import <Foundation/Foundation.h>
#import <objc/message.h>
#import "../../../.dart_tool/nutrient_ios_sdk/.build/artifacts/pspdfkit-sp/PSPDFKit/PSPDFKit.xcframework/ios-arm64_x86_64-simulator/PSPDFKit.framework/Headers/PSPDFKit.h"
#import "../../../.dart_tool/nutrient_ios_sdk/.build/artifacts/pspdfkit-sp/PSPDFKitUI/PSPDFKitUI.xcframework/ios-arm64_x86_64-simulator/PSPDFKitUI.framework/Headers/PSPDFKitUI.h"
#import "../../../ios/ffi/NutrientFFI.h"

#if !__has_feature(objc_arc)
#error "This file must be compiled with ARC enabled"
#endif

#pragma clang diagnostic push
#pragma clang diagnostic ignored "-Wundeclared-selector"

typedef struct {
  int64_t version;
  void* (*newWaiter)(void);
  void (*awaitWaiter)(void*);
  void* (*currentIsolate)(void);
  void (*enterIsolate)(void*);
  void (*exitIsolate)(void);
  int64_t (*getMainPortId)(void);
  bool (*getCurrentThreadOwnsIsolate)(int64_t);
  void (*invokeListenerPortBlock)(int64_t port, void*);
  void (*invokeBlockingPortBlock)(int64_t port, void*, void*);
} DOBJC_Context;

id objc_retainBlock(id);

#define BLOCKING_BLOCK_IMPL(ctx, TYPE, SIG, INVOKE_DIRECT, INVOKE_LISTENER)    \
  assert(ctx->version >= 1);                                                   \
  void* targetIsolate = ctx->currentIsolate();                                 \
  int64_t targetPort = ctx->getMainPortId == NULL ? 0 : ctx->getMainPortId();  \
  __block __weak TYPE weakSelfBlock = nil;                                     \
  TYPE strongSelfBlock = [SIG {                                                \
    void* currentIsolate = ctx->currentIsolate();                              \
    bool mayEnterIsolate =                                                     \
        currentIsolate == NULL &&                                              \
        ctx->getCurrentThreadOwnsIsolate != NULL &&                            \
        ctx->getCurrentThreadOwnsIsolate(targetPort);                          \
    if (currentIsolate == targetIsolate || mayEnterIsolate) {                  \
      if (mayEnterIsolate) {                                                   \
        ctx->enterIsolate(targetIsolate);                                      \
      }                                                                        \
      INVOKE_DIRECT;                                                           \
      if (mayEnterIsolate) {                                                   \
        ctx->exitIsolate();                                                    \
      }                                                                        \
    } else {                                                                   \
      void* waiter = ctx->newWaiter();                                         \
      TYPE selfRetain = [weakSelfBlock copy];                                  \
      INVOKE_LISTENER;                                                         \
      ctx->awaitWaiter(waiter);                                                \
      (void)selfRetain;                                                        \
    }                                                                          \
  } copy];                                                                     \
  weakSelfBlock = strongSelfBlock;                                             \
  return strongSelfBlock;


__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_NSTextLocation(void) { return @protocol(NSTextLocation); }

typedef double  (^_ProtocolTrampoline)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
double  _1l3utbs_protocolTrampoline_tfvuzk(id target, void * sel) {
  return ((_ProtocolTrampoline)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef double  (^_ProtocolTrampoline_1)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
double  _1l3utbs_protocolTrampoline_1x666sm(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_1)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef struct CGPoint  (^_ProtocolTrampoline_2)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
struct CGPoint  _1l3utbs_protocolTrampoline_1hsw88y(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_2)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef struct CGRect  (^_ProtocolTrampoline_3)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
struct CGRect  _1l3utbs_protocolTrampoline_1c3uc0w(id target, void * sel) {
  return ((_ProtocolTrampoline_3)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef struct CGRect  (^_ProtocolTrampoline_4)(void * sel, id arg1, PSPDFFlexibleToolbarPosition arg2);
__attribute__((visibility("default"))) __attribute__((used))
struct CGRect  _1l3utbs_protocolTrampoline_13kna1w(id target, void * sel, id arg1, PSPDFFlexibleToolbarPosition arg2) {
  return ((_ProtocolTrampoline_4)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef struct CGSize  (^_ProtocolTrampoline_5)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
struct CGSize  _1l3utbs_protocolTrampoline_1j20mp(id target, void * sel) {
  return ((_ProtocolTrampoline_5)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef struct CGSize  (^_ProtocolTrampoline_6)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
struct CGSize  _1l3utbs_protocolTrampoline_ckubc3(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_6)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef struct CGSize  (^_ProtocolTrampoline_7)(void * sel, id arg1, id arg2, id arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
struct CGSize  _1l3utbs_protocolTrampoline_jdolg0(id target, void * sel, id arg1, id arg2, id arg3, id arg4) {
  return ((_ProtocolTrampoline_7)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef struct CGSize  (^_ProtocolTrampoline_8)(void * sel, id arg1, id arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
struct CGSize  _1l3utbs_protocolTrampoline_141imqv(id target, void * sel, id arg1, id arg2, long arg3) {
  return ((_ProtocolTrampoline_8)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef struct CGSize  (^_ProtocolTrampoline_9)(void * sel, id arg1, struct CGSize arg2);
__attribute__((visibility("default"))) __attribute__((used))
struct CGSize  _1l3utbs_protocolTrampoline_gnbb7x(id target, void * sel, id arg1, struct CGSize arg2) {
  return ((_ProtocolTrampoline_9)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef int32_t  (^_ProtocolTrampoline_10)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
int32_t  _1l3utbs_protocolTrampoline_zksw7k(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_10)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_11)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1mbt9g9(id target, void * sel) {
  return ((_ProtocolTrampoline_11)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef id  (^_ProtocolTrampoline_12)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_zi5eed(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_12)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_13)(void * sel, id * arg1);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_361moc(id target, void * sel, id * arg1) {
  return ((_ProtocolTrampoline_13)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef id  (^_ProtocolTrampoline_14)(void * sel, id arg1, id * arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_10s6poe(id target, void * sel, id arg1, id * arg2) {
  return ((_ProtocolTrampoline_14)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_15)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_xr62hr(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_15)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef id  (^_ProtocolTrampoline_16)(void * sel, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_3nbx5e(id target, void * sel, unsigned long arg1) {
  return ((_ProtocolTrampoline_16)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef id  (^_ProtocolTrampoline_17)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1yw2rcr(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_17)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef NSComparisonResult  (^_ProtocolTrampoline_18)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
NSComparisonResult  _1l3utbs_protocolTrampoline_1xws32k(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_18)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef id  (^_ProtocolTrampoline_19)(void * sel, id arg1, PSPDFSignatureHashAlgorithm arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_wzff2j(id target, void * sel, id arg1, PSPDFSignatureHashAlgorithm arg2) {
  return ((_ProtocolTrampoline_19)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_20)(void * sel, id arg1, NSDataReadingOptions arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_fscnsh(id target, void * sel, id arg1, NSDataReadingOptions arg2, id * arg3) {
  return ((_ProtocolTrampoline_20)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef id  (^_ProtocolTrampoline_21)(void * sel, uint64_t arg1, uint64_t arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_wbvms8(id target, void * sel, uint64_t arg1, uint64_t arg2, id * arg3) {
  return ((_ProtocolTrampoline_21)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef id  (^_ProtocolTrampoline_22)(void * sel, id arg1, id arg2, NSDirectoryEnumerationOptions arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_18a1ztj(id target, void * sel, id arg1, id arg2, NSDirectoryEnumerationOptions arg3, id arg4) {
  return ((_ProtocolTrampoline_22)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef long  (^_ProtocolTrampoline_23)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
long  _1l3utbs_protocolTrampoline_sqbvvb(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_23)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef long  (^_ProtocolTrampoline_24)(void * sel, id arg1, long arg2);
__attribute__((visibility("default"))) __attribute__((used))
long  _1l3utbs_protocolTrampoline_1e5b3dp(id target, void * sel, id arg1, long arg2) {
  return ((_ProtocolTrampoline_24)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef unsigned long  (^_ProtocolTrampoline_25)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
unsigned long  _1l3utbs_protocolTrampoline_18rn8gi(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_25)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef id  (^_ProtocolTrampoline_26)(void * sel, id arg1, id * arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_e41i8j(id target, void * sel, id arg1, id * arg2, id * arg3) {
  return ((_ProtocolTrampoline_26)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef id  (^_ProtocolTrampoline_27)(void * sel, id arg1, id arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_10z9f5k(id target, void * sel, id arg1, id arg2, id * arg3) {
  return ((_ProtocolTrampoline_27)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef PSPDFDataProvidingAdditionalOperations  (^_ProtocolTrampoline_28)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFDataProvidingAdditionalOperations  _1l3utbs_protocolTrampoline_dzi011(id target, void * sel) {
  return ((_ProtocolTrampoline_28)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef PSPDFDataSinkOptions  (^_ProtocolTrampoline_29)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFDataSinkOptions  _1l3utbs_protocolTrampoline_15lqesn(id target, void * sel) {
  return ((_ProtocolTrampoline_29)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef PSPDFDocumentViewLayoutPageMode  (^_ProtocolTrampoline_30)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFDocumentViewLayoutPageMode  _1l3utbs_protocolTrampoline_s32atu(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_30)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef id  (^_ProtocolTrampoline_31)(void * sel, id arg1, unsigned long arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_skjqxk(id target, void * sel, id arg1, unsigned long arg2) {
  return ((_ProtocolTrampoline_31)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef PSPDFKnobType  (^_ProtocolTrampoline_32)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFKnobType  _1l3utbs_protocolTrampoline_zwtboe(id target, void * sel) {
  return ((_ProtocolTrampoline_32)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef unsigned long  (^_ProtocolTrampoline_33)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
unsigned long  _1l3utbs_protocolTrampoline_1xrqj4g(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_33)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_34)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_zb0vvk(id target, void * sel) {
  return ((_ProtocolTrampoline_34)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef id  (^_ProtocolTrampoline_35)(void * sel, id arg1, PSPDFAppearanceMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1mtxout(id target, void * sel, id arg1, PSPDFAppearanceMode arg2) {
  return ((_ProtocolTrampoline_35)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef PSPDFSignatureEncryptionAlgorithm  (^_ProtocolTrampoline_36)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFSignatureEncryptionAlgorithm  _1l3utbs_protocolTrampoline_75mtla(id target, void * sel) {
  return ((_ProtocolTrampoline_36)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef PSPDFSignatureEncryptionAlgorithm  (^_ProtocolTrampoline_37)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFSignatureEncryptionAlgorithm  _1l3utbs_protocolTrampoline_1027no2(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_37)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef PSPDFSignatureHashAlgorithm  (^_ProtocolTrampoline_38)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFSignatureHashAlgorithm  _1l3utbs_protocolTrampoline_1xiub93(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_38)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef PSPDFStatefulViewState  (^_ProtocolTrampoline_39)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFStatefulViewState  _1l3utbs_protocolTrampoline_14gp5q4(id target, void * sel) {
  return ((_ProtocolTrampoline_39)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef PSPDFViewMode  (^_ProtocolTrampoline_40)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
PSPDFViewMode  _1l3utbs_protocolTrampoline_r3qxbg(id target, void * sel) {
  return ((_ProtocolTrampoline_40)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef UIBarStyle  (^_ProtocolTrampoline_41)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
UIBarStyle  _1l3utbs_protocolTrampoline_15h7u8f(id target, void * sel) {
  return ((_ProtocolTrampoline_41)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef id  (^_ProtocolTrampoline_42)(void * sel, id arg1, struct CGPoint arg2, id arg3, PSPDFEditMenuAppearance arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1vh6qro(id target, void * sel, id arg1, struct CGPoint arg2, id arg3, PSPDFEditMenuAppearance arg4, id arg5) {
  return ((_ProtocolTrampoline_42)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef id  (^_ProtocolTrampoline_43)(void * sel, id arg1, id arg2, id arg3, PSPDFEditMenuAppearance arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1knryfr(id target, void * sel, id arg1, id arg2, id arg3, PSPDFEditMenuAppearance arg4, id arg5) {
  return ((_ProtocolTrampoline_43)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef id  (^_ProtocolTrampoline_44)(void * sel, id arg1, id arg2, BOOL arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1p3knoe(id target, void * sel, id arg1, id arg2, BOOL arg3, id arg4) {
  return ((_ProtocolTrampoline_44)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef id  (^_ProtocolTrampoline_45)(void * sel, id arg1, id arg2, id arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_qfyidt(id target, void * sel, id arg1, id arg2, id arg3, id arg4) {
  return ((_ProtocolTrampoline_45)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef uint64_t  (^_ProtocolTrampoline_46)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
uint64_t  _1l3utbs_protocolTrampoline_k3xjiw(id target, void * sel) {
  return ((_ProtocolTrampoline_46)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef BOOL  (^_ProtocolTrampoline_47)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_e3qsqz(id target, void * sel) {
  return ((_ProtocolTrampoline_47)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

typedef BOOL  (^_ProtocolTrampoline_48)(void * sel, struct CGPoint arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1umlnay(id target, void * sel, struct CGPoint arg1, id arg2) {
  return ((_ProtocolTrampoline_48)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_49)(void * sel, id arg1, id * arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_joosg4(id target, void * sel, id arg1, id * arg2) {
  return ((_ProtocolTrampoline_49)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_50)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_3su7tt(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_50)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef BOOL  (^_ProtocolTrampoline_51)(void * sel, id arg1, id arg2, NSDataWritingOptions arg3, id * arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1lq5n21(id target, void * sel, id arg1, id arg2, NSDataWritingOptions arg3, id * arg4) {
  return ((_ProtocolTrampoline_51)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_52)(void * sel, id * arg1);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_jp3gca(id target, void * sel, id * arg1) {
  return ((_ProtocolTrampoline_52)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef BOOL  (^_ProtocolTrampoline_53)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_jk8du5(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_53)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_54)(void * sel, id arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1kxrxpn(id target, void * sel, id arg1, BOOL * arg2) {
  return ((_ProtocolTrampoline_54)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_55)(void * sel, id arg1, BOOL arg2, id arg3, id * arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_10qmkm6(id target, void * sel, id arg1, BOOL arg2, id arg3, id * arg4) {
  return ((_ProtocolTrampoline_55)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_56)(void * sel, unsigned long arg1, unsigned long arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1w2yxsc(id target, void * sel, unsigned long arg1, unsigned long arg2, id * arg3) {
  return ((_ProtocolTrampoline_56)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_57)(void * sel, unsigned long arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_hjahug(id target, void * sel, unsigned long arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_57)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_58)(void * sel, id arg1, id * arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1lvll7z(id target, void * sel, id arg1, id * arg2, id arg3) {
  return ((_ProtocolTrampoline_58)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_59)(void * sel, id arg1, id arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_oqebfq(id target, void * sel, id arg1, id arg2, id * arg3) {
  return ((_ProtocolTrampoline_59)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_60)(void * sel, id arg1, id arg2, id arg3, NSFileManagerItemReplacementOptions arg4, id * arg5, id * arg6);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_ezlmno(id target, void * sel, id arg1, id arg2, id arg3, NSFileManagerItemReplacementOptions arg4, id * arg5, id * arg6) {
  return ((_ProtocolTrampoline_60)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5, arg6);
}

typedef BOOL  (^_ProtocolTrampoline_61)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_7rhb6y(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_61)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_62)(void * sel, id arg1, struct CGRect arg2, unsigned long arg3, BOOL arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1suwsgt(id target, void * sel, id arg1, struct CGRect arg2, unsigned long arg3, BOOL arg4, id arg5) {
  return ((_ProtocolTrampoline_62)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_63)(void * sel, id arg1, id arg2, id arg3, id arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1yi3beh(id target, void * sel, id arg1, id arg2, id arg3, id arg4, id arg5) {
  return ((_ProtocolTrampoline_63)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_64)(void * sel, id arg1, PSPDFAnnotationZIndexMove arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1xgs5se(id target, void * sel, id arg1, PSPDFAnnotationZIndexMove arg2) {
  return ((_ProtocolTrampoline_64)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_65)(void * sel, PSPDFAnnotationZIndexMove arg1, unsigned long arg2, id * arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_fkispk(id target, void * sel, PSPDFAnnotationZIndexMove arg1, unsigned long arg2, id * arg3) {
  return ((_ProtocolTrampoline_65)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef BOOL  (^_ProtocolTrampoline_66)(void * sel, id arg1, unsigned long arg2, id arg3, id * arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_upqs9t(id target, void * sel, id arg1, unsigned long arg2, id arg3, id * arg4) {
  return ((_ProtocolTrampoline_66)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_67)(void * sel, id arg1, id arg2, id arg3, PSPDFFileConflictResolution arg4, id * arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_pctdvv(id target, void * sel, id arg1, id arg2, id arg3, PSPDFFileConflictResolution arg4, id * arg5) {
  return ((_ProtocolTrampoline_67)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_68)(void * sel, id arg1, id arg2, id arg3, PSPDFFileConflictType arg4, PSPDFFileConflictResolution * arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1lgerdv(id target, void * sel, id arg1, id arg2, id arg3, PSPDFFileConflictType arg4, PSPDFFileConflictResolution * arg5) {
  return ((_ProtocolTrampoline_68)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_69)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_2n06mv(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_69)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_70)(void * sel, PSPDFFileConflictResolution arg1, id * arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_11rwx0l(id target, void * sel, PSPDFFileConflictResolution arg1, id * arg2) {
  return ((_ProtocolTrampoline_70)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_71)(void * sel, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_15ssoz8(id target, void * sel, unsigned long arg1) {
  return ((_ProtocolTrampoline_71)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef BOOL  (^_ProtocolTrampoline_72)(void * sel, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_9k4e9l(id target, void * sel, id arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_72)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_73)(void * sel, id arg1, struct CGPoint arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_g0ff12(id target, void * sel, id arg1, struct CGPoint arg2) {
  return ((_ProtocolTrampoline_73)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_74)(void * sel, id arg1, id arg2, id arg3, struct CGRect arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_h7kw4q(id target, void * sel, id arg1, id arg2, id arg3, struct CGRect arg4) {
  return ((_ProtocolTrampoline_74)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_75)(void * sel, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_114y1g8(id target, void * sel, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5) {
  return ((_ProtocolTrampoline_75)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_76)(void * sel, id arg1, id arg2, struct CGPoint arg3, id arg4, id arg5, struct CGPoint arg6);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1c3eadv(id target, void * sel, id arg1, id arg2, struct CGPoint arg3, id arg4, id arg5, struct CGPoint arg6) {
  return ((_ProtocolTrampoline_76)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5, arg6);
}

typedef BOOL  (^_ProtocolTrampoline_77)(void * sel, id arg1, id arg2, id arg3, BOOL arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_19icu2t(id target, void * sel, id arg1, id arg2, id arg3, BOOL arg4) {
  return ((_ProtocolTrampoline_77)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_78)(void * sel, id arg1, id arg2, BOOL arg3, id arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_149puq(id target, void * sel, id arg1, id arg2, BOOL arg3, id arg4, id arg5) {
  return ((_ProtocolTrampoline_78)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

typedef BOOL  (^_ProtocolTrampoline_79)(void * sel, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_2pswnb(id target, void * sel, BOOL arg1) {
  return ((_ProtocolTrampoline_79)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef BOOL  (^_ProtocolTrampoline_80)(void * sel, BOOL arg1, id arg2, id arg3, id * arg4);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1echywy(id target, void * sel, BOOL arg1, id arg2, id arg3, id * arg4) {
  return ((_ProtocolTrampoline_80)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

typedef BOOL  (^_ProtocolTrampoline_81)(void * sel, void * arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_afzlid(id target, void * sel, void * arg1, id arg2) {
  return ((_ProtocolTrampoline_81)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef BOOL  (^_ProtocolTrampoline_82)(void * sel, id arg1, BOOL arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
BOOL  _1l3utbs_protocolTrampoline_1lce076(id target, void * sel, id arg1, BOOL arg2, id arg3) {
  return ((_ProtocolTrampoline_82)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

typedef char *  (^_ProtocolTrampoline_83)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
char *  _1l3utbs_protocolTrampoline_llgiz7(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_83)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

typedef unsigned long  (^_ProtocolTrampoline_84)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
unsigned long  _1l3utbs_protocolTrampoline_1ckyi24(id target, void * sel) {
  return ((_ProtocolTrampoline_84)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1pl9qdv : NSObject
@property (copy) id block;

@end
@implementation _1l3utbs_BlockArgs_1pl9qdv
@end

typedef void  (^_ListenerTrampoline)(void);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline _1l3utbs_wrapListenerBlock_1pl9qdv(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline weakSelfBlock = nil;
  _ListenerTrampoline strongSelfBlock = [^void() {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pl9qdv* args = [[_1l3utbs_BlockArgs_1pl9qdv alloc] init];
      args.block = weakSelfBlock;
      
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline)(void * waiter);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline _1l3utbs_wrapBlockingBlock_1pl9qdv(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline, ^void(), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pl9qdv* args = [[_1l3utbs_BlockArgs_1pl9qdv alloc] init];
      args.block = weakSelfBlock;
      
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pl9qdv* args = [[_1l3utbs_BlockArgs_1pl9qdv alloc] init];
      args.block = weakSelfBlock;
      
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_d5qk2g : NSObject
@property (copy) id block;
@property int64_t arg0;
@property uint32_t arg1;
@property uint64_t arg2;
@property float arg3;
@end
@implementation _1l3utbs_BlockArgs_d5qk2g
@end

typedef void  (^_ListenerTrampoline_1)(int64_t arg0, uint32_t arg1, uint64_t arg2, float arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_1 _1l3utbs_wrapListenerBlock_d5qk2g(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_1 weakSelfBlock = nil;
  _ListenerTrampoline_1 strongSelfBlock = [^void(int64_t arg0, uint32_t arg1, uint64_t arg2, float arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_d5qk2g* args = [[_1l3utbs_BlockArgs_d5qk2g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_1)(void * waiter, int64_t arg0, uint32_t arg1, uint64_t arg2, float arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_1 _1l3utbs_wrapBlockingBlock_d5qk2g(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_1, ^void(int64_t arg0, uint32_t arg1, uint64_t arg2, float arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_d5qk2g* args = [[_1l3utbs_BlockArgs_d5qk2g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_d5qk2g* args = [[_1l3utbs_BlockArgs_d5qk2g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1dy5sj5 : NSObject
@property (copy) id block;
@property int64_t arg0;
@property uint8_t arg1;
@property long arg2;
@property uint8_t * arg3;
@end
@implementation _1l3utbs_BlockArgs_1dy5sj5
@end

typedef void  (^_ListenerTrampoline_2)(int64_t arg0, uint8_t arg1, long arg2, uint8_t * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_2 _1l3utbs_wrapListenerBlock_1dy5sj5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_2 weakSelfBlock = nil;
  _ListenerTrampoline_2 strongSelfBlock = [^void(int64_t arg0, uint8_t arg1, long arg2, uint8_t * arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1dy5sj5* args = [[_1l3utbs_BlockArgs_1dy5sj5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_2)(void * waiter, int64_t arg0, uint8_t arg1, long arg2, uint8_t * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_2 _1l3utbs_wrapBlockingBlock_1dy5sj5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_2, ^void(int64_t arg0, uint8_t arg1, long arg2, uint8_t * arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1dy5sj5* args = [[_1l3utbs_BlockArgs_1dy5sj5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1dy5sj5* args = [[_1l3utbs_BlockArgs_1dy5sj5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_xr8iv0 : NSObject
@property (copy) id block;
@property uint64_t arg0;
@property float arg1;
@end
@implementation _1l3utbs_BlockArgs_xr8iv0
@end

typedef void  (^_ListenerTrampoline_3)(uint64_t arg0, float arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_3 _1l3utbs_wrapListenerBlock_xr8iv0(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_3 weakSelfBlock = nil;
  _ListenerTrampoline_3 strongSelfBlock = [^void(uint64_t arg0, float arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xr8iv0* args = [[_1l3utbs_BlockArgs_xr8iv0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_3)(void * waiter, uint64_t arg0, float arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_3 _1l3utbs_wrapBlockingBlock_xr8iv0(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_3, ^void(uint64_t arg0, float arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xr8iv0* args = [[_1l3utbs_BlockArgs_xr8iv0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xr8iv0* args = [[_1l3utbs_BlockArgs_xr8iv0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_142x8lj : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property float arg1;
@end
@implementation _1l3utbs_BlockArgs_142x8lj
@end

typedef void  (^_ListenerTrampoline_4)(id arg0, float arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_4 _1l3utbs_wrapListenerBlock_142x8lj(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_4 weakSelfBlock = nil;
  _ListenerTrampoline_4 strongSelfBlock = [^void(id arg0, float arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_142x8lj* args = [[_1l3utbs_BlockArgs_142x8lj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_4)(void * waiter, id arg0, float arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_4 _1l3utbs_wrapBlockingBlock_142x8lj(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_4, ^void(id arg0, float arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_142x8lj* args = [[_1l3utbs_BlockArgs_142x8lj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_142x8lj* args = [[_1l3utbs_BlockArgs_142x8lj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_c466x6 : NSObject
@property (copy) id block;
@property AUVoiceIOSpeechActivityEvent arg0;
@end
@implementation _1l3utbs_BlockArgs_c466x6
@end

typedef void  (^_ListenerTrampoline_5)(AUVoiceIOSpeechActivityEvent arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_5 _1l3utbs_wrapListenerBlock_c466x6(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_5 weakSelfBlock = nil;
  _ListenerTrampoline_5 strongSelfBlock = [^void(AUVoiceIOSpeechActivityEvent arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c466x6* args = [[_1l3utbs_BlockArgs_c466x6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_5)(void * waiter, AUVoiceIOSpeechActivityEvent arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_5 _1l3utbs_wrapBlockingBlock_c466x6(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_5, ^void(AUVoiceIOSpeechActivityEvent arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c466x6* args = [[_1l3utbs_BlockArgs_c466x6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c466x6* args = [[_1l3utbs_BlockArgs_c466x6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_xtuoz7 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@end
@implementation _1l3utbs_BlockArgs_xtuoz7
@end

typedef void  (^_ListenerTrampoline_6)(id arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_6 _1l3utbs_wrapListenerBlock_xtuoz7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_6 weakSelfBlock = nil;
  _ListenerTrampoline_6 strongSelfBlock = [^void(id arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xtuoz7* args = [[_1l3utbs_BlockArgs_xtuoz7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_6)(void * waiter, id arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_6 _1l3utbs_wrapBlockingBlock_xtuoz7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_6, ^void(id arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xtuoz7* args = [[_1l3utbs_BlockArgs_xtuoz7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_xtuoz7* args = [[_1l3utbs_BlockArgs_xtuoz7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_pfv6jd : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_pfv6jd
@end

typedef void  (^_ListenerTrampoline_7)(id arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_7 _1l3utbs_wrapListenerBlock_pfv6jd(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_7 weakSelfBlock = nil;
  _ListenerTrampoline_7 strongSelfBlock = [^void(id arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pfv6jd* args = [[_1l3utbs_BlockArgs_pfv6jd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_7)(void * waiter, id arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_7 _1l3utbs_wrapBlockingBlock_pfv6jd(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_7, ^void(id arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pfv6jd* args = [[_1l3utbs_BlockArgs_pfv6jd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pfv6jd* args = [[_1l3utbs_BlockArgs_pfv6jd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_go4t5m : NSObject
@property (copy) id block;
@property AVAudioPlayerNodeCompletionCallbackType arg0;
@end
@implementation _1l3utbs_BlockArgs_go4t5m
@end

typedef void  (^_ListenerTrampoline_8)(AVAudioPlayerNodeCompletionCallbackType arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_8 _1l3utbs_wrapListenerBlock_go4t5m(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_8 weakSelfBlock = nil;
  _ListenerTrampoline_8 strongSelfBlock = [^void(AVAudioPlayerNodeCompletionCallbackType arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_go4t5m* args = [[_1l3utbs_BlockArgs_go4t5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_8)(void * waiter, AVAudioPlayerNodeCompletionCallbackType arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_8 _1l3utbs_wrapBlockingBlock_go4t5m(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_8, ^void(AVAudioPlayerNodeCompletionCallbackType arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_go4t5m* args = [[_1l3utbs_BlockArgs_go4t5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_go4t5m* args = [[_1l3utbs_BlockArgs_go4t5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_7at20g : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property double * arg1;
@property BOOL * arg2;
@end
@implementation _1l3utbs_BlockArgs_7at20g
@end

typedef void  (^_ListenerTrampoline_9)(id arg0, double * arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_9 _1l3utbs_wrapListenerBlock_7at20g(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_9 weakSelfBlock = nil;
  _ListenerTrampoline_9 strongSelfBlock = [^void(id arg0, double * arg1, BOOL * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_7at20g* args = [[_1l3utbs_BlockArgs_7at20g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_9)(void * waiter, id arg0, double * arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_9 _1l3utbs_wrapBlockingBlock_7at20g(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_9, ^void(id arg0, double * arg1, BOOL * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_7at20g* args = [[_1l3utbs_BlockArgs_7at20g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_7at20g* args = [[_1l3utbs_BlockArgs_7at20g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_qf8tk6 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property double arg2;
@end
@implementation _1l3utbs_BlockArgs_qf8tk6
@end

typedef void  (^_ListenerTrampoline_10)(id arg0, id arg1, double arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_10 _1l3utbs_wrapListenerBlock_qf8tk6(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_10 weakSelfBlock = nil;
  _ListenerTrampoline_10 strongSelfBlock = [^void(id arg0, id arg1, double arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qf8tk6* args = [[_1l3utbs_BlockArgs_qf8tk6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_10)(void * waiter, id arg0, id arg1, double arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_10 _1l3utbs_wrapBlockingBlock_qf8tk6(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_10, ^void(id arg0, id arg1, double arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qf8tk6* args = [[_1l3utbs_BlockArgs_qf8tk6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qf8tk6* args = [[_1l3utbs_BlockArgs_qf8tk6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1v0mrw4 : NSObject
@property (copy) id block;
@property struct OpaqueAudioQueue * arg0;
@property struct AudioQueueBuffer * arg1;
@end
@implementation _1l3utbs_BlockArgs_1v0mrw4
@end

typedef void  (^_ListenerTrampoline_11)(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_11 _1l3utbs_wrapListenerBlock_1v0mrw4(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_11 weakSelfBlock = nil;
  _ListenerTrampoline_11 strongSelfBlock = [^void(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1v0mrw4* args = [[_1l3utbs_BlockArgs_1v0mrw4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_11)(void * waiter, struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_11 _1l3utbs_wrapBlockingBlock_1v0mrw4(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_11, ^void(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1v0mrw4* args = [[_1l3utbs_BlockArgs_1v0mrw4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1v0mrw4* args = [[_1l3utbs_BlockArgs_1v0mrw4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_uefqw7 : NSObject
@property (copy) id block;
@property struct OpaqueAudioQueue * arg0;
@property struct AudioQueueBuffer * arg1;
@property struct AudioTimeStamp * arg2;
@property unsigned arg3;
@property struct AudioStreamPacketDescription * arg4;
@end
@implementation _1l3utbs_BlockArgs_uefqw7
@end

typedef void  (^_ListenerTrampoline_12)(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1, struct AudioTimeStamp * arg2, unsigned arg3, struct AudioStreamPacketDescription * arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_12 _1l3utbs_wrapListenerBlock_uefqw7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_12 weakSelfBlock = nil;
  _ListenerTrampoline_12 strongSelfBlock = [^void(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1, struct AudioTimeStamp * arg2, unsigned arg3, struct AudioStreamPacketDescription * arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_uefqw7* args = [[_1l3utbs_BlockArgs_uefqw7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_12)(void * waiter, struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1, struct AudioTimeStamp * arg2, unsigned arg3, struct AudioStreamPacketDescription * arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_12 _1l3utbs_wrapBlockingBlock_uefqw7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_12, ^void(struct OpaqueAudioQueue * arg0, struct AudioQueueBuffer * arg1, struct AudioTimeStamp * arg2, unsigned arg3, struct AudioStreamPacketDescription * arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_uefqw7* args = [[_1l3utbs_BlockArgs_uefqw7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_uefqw7* args = [[_1l3utbs_BlockArgs_uefqw7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1sfe49o : NSObject
@property (copy) id block;
@property AudioUnitRemoteControlEvent arg0;
@end
@implementation _1l3utbs_BlockArgs_1sfe49o
@end

typedef void  (^_ListenerTrampoline_13)(AudioUnitRemoteControlEvent arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_13 _1l3utbs_wrapListenerBlock_1sfe49o(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_13 weakSelfBlock = nil;
  _ListenerTrampoline_13 strongSelfBlock = [^void(AudioUnitRemoteControlEvent arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1sfe49o* args = [[_1l3utbs_BlockArgs_1sfe49o alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_13)(void * waiter, AudioUnitRemoteControlEvent arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_13 _1l3utbs_wrapBlockingBlock_1sfe49o(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_13, ^void(AudioUnitRemoteControlEvent arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1sfe49o* args = [[_1l3utbs_BlockArgs_1sfe49o alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1sfe49o* args = [[_1l3utbs_BlockArgs_1sfe49o alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1jn8q5n : NSObject
@property (copy) id block;
@property AudioUnitRenderActionFlags arg0;
@property struct AudioTimeStamp * arg1;
@property uint32_t arg2;
@property long arg3;
@end
@implementation _1l3utbs_BlockArgs_1jn8q5n
@end

typedef void  (^_ListenerTrampoline_14)(AudioUnitRenderActionFlags arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_14 _1l3utbs_wrapListenerBlock_1jn8q5n(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_14 weakSelfBlock = nil;
  _ListenerTrampoline_14 strongSelfBlock = [^void(AudioUnitRenderActionFlags arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1jn8q5n* args = [[_1l3utbs_BlockArgs_1jn8q5n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_14)(void * waiter, AudioUnitRenderActionFlags arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_14 _1l3utbs_wrapBlockingBlock_1jn8q5n(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_14, ^void(AudioUnitRenderActionFlags arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1jn8q5n* args = [[_1l3utbs_BlockArgs_1jn8q5n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1jn8q5n* args = [[_1l3utbs_BlockArgs_1jn8q5n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_18q2rn5 : NSObject
@property (copy) id block;
@property AudioUnitRenderActionFlags * arg0;
@property struct AudioTimeStamp * arg1;
@property uint32_t arg2;
@property long arg3;
@end
@implementation _1l3utbs_BlockArgs_18q2rn5
@end

typedef void  (^_ListenerTrampoline_15)(AudioUnitRenderActionFlags * arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_15 _1l3utbs_wrapListenerBlock_18q2rn5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_15 weakSelfBlock = nil;
  _ListenerTrampoline_15 strongSelfBlock = [^void(AudioUnitRenderActionFlags * arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18q2rn5* args = [[_1l3utbs_BlockArgs_18q2rn5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_15)(void * waiter, AudioUnitRenderActionFlags * arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_15 _1l3utbs_wrapBlockingBlock_18q2rn5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_15, ^void(AudioUnitRenderActionFlags * arg0, struct AudioTimeStamp * arg1, uint32_t arg2, long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18q2rn5* args = [[_1l3utbs_BlockArgs_18q2rn5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18q2rn5* args = [[_1l3utbs_BlockArgs_18q2rn5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1208de5 : NSObject
@property (copy) id block;
@property struct AudioUnitRenderContext * arg0;
@end
@implementation _1l3utbs_BlockArgs_1208de5
@end

typedef void  (^_ListenerTrampoline_16)(struct AudioUnitRenderContext * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_16 _1l3utbs_wrapListenerBlock_1208de5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_16 weakSelfBlock = nil;
  _ListenerTrampoline_16 strongSelfBlock = [^void(struct AudioUnitRenderContext * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1208de5* args = [[_1l3utbs_BlockArgs_1208de5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_16)(void * waiter, struct AudioUnitRenderContext * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_16 _1l3utbs_wrapBlockingBlock_1208de5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_16, ^void(struct AudioUnitRenderContext * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1208de5* args = [[_1l3utbs_BlockArgs_1208de5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1208de5* args = [[_1l3utbs_BlockArgs_1208de5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_eekmh7 : NSObject
@property (copy) id block;
@property struct CGContext * arg0;
@end
@implementation _1l3utbs_BlockArgs_eekmh7
@end

typedef void  (^_ListenerTrampoline_17)(struct CGContext * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_17 _1l3utbs_wrapListenerBlock_eekmh7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_17 weakSelfBlock = nil;
  _ListenerTrampoline_17 strongSelfBlock = [^void(struct CGContext * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_eekmh7* args = [[_1l3utbs_BlockArgs_eekmh7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_17)(void * waiter, struct CGContext * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_17 _1l3utbs_wrapBlockingBlock_eekmh7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_17, ^void(struct CGContext * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_eekmh7* args = [[_1l3utbs_BlockArgs_eekmh7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_eekmh7* args = [[_1l3utbs_BlockArgs_eekmh7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_htoix7 : NSObject
@property (copy) id block;
@property struct CGContext * arg0;
@property unsigned long arg1;
@property struct CGRect arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_htoix7
@end

typedef void  (^_ListenerTrampoline_18)(struct CGContext * arg0, unsigned long arg1, struct CGRect arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_18 _1l3utbs_wrapListenerBlock_htoix7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_18 weakSelfBlock = nil;
  _ListenerTrampoline_18 strongSelfBlock = [^void(struct CGContext * arg0, unsigned long arg1, struct CGRect arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_htoix7* args = [[_1l3utbs_BlockArgs_htoix7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_18)(void * waiter, struct CGContext * arg0, unsigned long arg1, struct CGRect arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_18 _1l3utbs_wrapBlockingBlock_htoix7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_18, ^void(struct CGContext * arg0, unsigned long arg1, struct CGRect arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_htoix7* args = [[_1l3utbs_BlockArgs_htoix7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_htoix7* args = [[_1l3utbs_BlockArgs_htoix7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1ctgxtl : NSObject
@property (copy) id block;
@property struct CGPathElement * arg0;
@end
@implementation _1l3utbs_BlockArgs_1ctgxtl
@end

typedef void  (^_ListenerTrampoline_19)(struct CGPathElement * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_19 _1l3utbs_wrapListenerBlock_1ctgxtl(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_19 weakSelfBlock = nil;
  _ListenerTrampoline_19 strongSelfBlock = [^void(struct CGPathElement * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1ctgxtl* args = [[_1l3utbs_BlockArgs_1ctgxtl alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_19)(void * waiter, struct CGPathElement * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_19 _1l3utbs_wrapBlockingBlock_1ctgxtl(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_19, ^void(struct CGPathElement * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1ctgxtl* args = [[_1l3utbs_BlockArgs_1ctgxtl alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1ctgxtl* args = [[_1l3utbs_BlockArgs_1ctgxtl alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_13lgpwz : NSObject
@property (copy) id block;
@property struct CGSize arg0;
@end
@implementation _1l3utbs_BlockArgs_13lgpwz
@end

typedef void  (^_ListenerTrampoline_20)(struct CGSize arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_20 _1l3utbs_wrapListenerBlock_13lgpwz(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_20 weakSelfBlock = nil;
  _ListenerTrampoline_20 strongSelfBlock = [^void(struct CGSize arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13lgpwz* args = [[_1l3utbs_BlockArgs_13lgpwz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_20)(void * waiter, struct CGSize arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_20 _1l3utbs_wrapBlockingBlock_13lgpwz(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_20, ^void(struct CGSize arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13lgpwz* args = [[_1l3utbs_BlockArgs_13lgpwz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13lgpwz* args = [[_1l3utbs_BlockArgs_13lgpwz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_19rd2sv : NSObject
@property (copy) id block;
@property struct opaqueCMBufferQueueTriggerToken * arg0;
@end
@implementation _1l3utbs_BlockArgs_19rd2sv
@end

typedef void  (^_ListenerTrampoline_21)(struct opaqueCMBufferQueueTriggerToken * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_21 _1l3utbs_wrapListenerBlock_19rd2sv(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_21 weakSelfBlock = nil;
  _ListenerTrampoline_21 strongSelfBlock = [^void(struct opaqueCMBufferQueueTriggerToken * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_19rd2sv* args = [[_1l3utbs_BlockArgs_19rd2sv alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_21)(void * waiter, struct opaqueCMBufferQueueTriggerToken * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_21 _1l3utbs_wrapBlockingBlock_19rd2sv(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_21, ^void(struct opaqueCMBufferQueueTriggerToken * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_19rd2sv* args = [[_1l3utbs_BlockArgs_19rd2sv alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_19rd2sv* args = [[_1l3utbs_BlockArgs_19rd2sv alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_lof6g0 : NSObject
@property (copy) id block;
@property int32_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_lof6g0
@end

typedef void  (^_ListenerTrampoline_22)(int32_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_22 _1l3utbs_wrapListenerBlock_lof6g0(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_22 weakSelfBlock = nil;
  _ListenerTrampoline_22 strongSelfBlock = [^void(int32_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lof6g0* args = [[_1l3utbs_BlockArgs_lof6g0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_22)(void * waiter, int32_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_22 _1l3utbs_wrapBlockingBlock_lof6g0(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_22, ^void(int32_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lof6g0* args = [[_1l3utbs_BlockArgs_lof6g0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lof6g0* args = [[_1l3utbs_BlockArgs_lof6g0 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_b3hvj9 : NSObject
@property (copy) id block;
@property struct opaqueCMSampleBuffer * arg0;
@end
@implementation _1l3utbs_BlockArgs_b3hvj9
@end

typedef void  (^_ListenerTrampoline_23)(struct opaqueCMSampleBuffer * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_23 _1l3utbs_wrapListenerBlock_b3hvj9(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_23 weakSelfBlock = nil;
  _ListenerTrampoline_23 strongSelfBlock = [^void(struct opaqueCMSampleBuffer * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_b3hvj9* args = [[_1l3utbs_BlockArgs_b3hvj9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_23)(void * waiter, struct opaqueCMSampleBuffer * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_23 _1l3utbs_wrapBlockingBlock_b3hvj9(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_23, ^void(struct opaqueCMSampleBuffer * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_b3hvj9* args = [[_1l3utbs_BlockArgs_b3hvj9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_b3hvj9* args = [[_1l3utbs_BlockArgs_b3hvj9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_3f698x : NSObject
@property (copy) id block;
@property struct opaqueCMSampleBuffer * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_3f698x
@end

typedef void  (^_ListenerTrampoline_24)(struct opaqueCMSampleBuffer * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_24 _1l3utbs_wrapListenerBlock_3f698x(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_24 weakSelfBlock = nil;
  _ListenerTrampoline_24 strongSelfBlock = [^void(struct opaqueCMSampleBuffer * arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_3f698x* args = [[_1l3utbs_BlockArgs_3f698x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_24)(void * waiter, struct opaqueCMSampleBuffer * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_24 _1l3utbs_wrapBlockingBlock_3f698x(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_24, ^void(struct opaqueCMSampleBuffer * arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_3f698x* args = [[_1l3utbs_BlockArgs_3f698x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_3f698x* args = [[_1l3utbs_BlockArgs_3f698x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1hznzoi : NSObject
@property (copy) id block;
@property CMTime arg0;
@end
@implementation _1l3utbs_BlockArgs_1hznzoi
@end

typedef void  (^_ListenerTrampoline_25)(CMTime arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_25 _1l3utbs_wrapListenerBlock_1hznzoi(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_25 weakSelfBlock = nil;
  _ListenerTrampoline_25 strongSelfBlock = [^void(CMTime arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hznzoi* args = [[_1l3utbs_BlockArgs_1hznzoi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_25)(void * waiter, CMTime arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_25 _1l3utbs_wrapBlockingBlock_1hznzoi(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_25, ^void(CMTime arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hznzoi* args = [[_1l3utbs_BlockArgs_1hznzoi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hznzoi* args = [[_1l3utbs_BlockArgs_1hznzoi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1gyb8q7 : NSObject
@property (copy) id block;
@property CMTime arg0;
@property struct CGImage * arg1;
@property CMTime arg2;
@property AVAssetImageGeneratorResult arg3;
@property (strong) id arg4;
@end
@implementation _1l3utbs_BlockArgs_1gyb8q7
@end

typedef void  (^_ListenerTrampoline_26)(CMTime arg0, struct CGImage * arg1, CMTime arg2, AVAssetImageGeneratorResult arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_26 _1l3utbs_wrapListenerBlock_1gyb8q7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_26 weakSelfBlock = nil;
  _ListenerTrampoline_26 strongSelfBlock = [^void(CMTime arg0, struct CGImage * arg1, CMTime arg2, AVAssetImageGeneratorResult arg3, id arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gyb8q7* args = [[_1l3utbs_BlockArgs_1gyb8q7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_26)(void * waiter, CMTime arg0, struct CGImage * arg1, CMTime arg2, AVAssetImageGeneratorResult arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_26 _1l3utbs_wrapBlockingBlock_1gyb8q7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_26, ^void(CMTime arg0, struct CGImage * arg1, CMTime arg2, AVAssetImageGeneratorResult arg3, id arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gyb8q7* args = [[_1l3utbs_BlockArgs_1gyb8q7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gyb8q7* args = [[_1l3utbs_BlockArgs_1gyb8q7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_fgo1sw : NSObject
@property (copy) id block;
@property CMTime arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_fgo1sw
@end

typedef void  (^_ListenerTrampoline_27)(CMTime arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_27 _1l3utbs_wrapListenerBlock_fgo1sw(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_27 weakSelfBlock = nil;
  _ListenerTrampoline_27 strongSelfBlock = [^void(CMTime arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fgo1sw* args = [[_1l3utbs_BlockArgs_fgo1sw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_27)(void * waiter, CMTime arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_27 _1l3utbs_wrapBlockingBlock_fgo1sw(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_27, ^void(CMTime arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fgo1sw* args = [[_1l3utbs_BlockArgs_fgo1sw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fgo1sw* args = [[_1l3utbs_BlockArgs_fgo1sw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_14v8ia : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property struct CGPoint arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_14v8ia
@end

typedef void  (^_ListenerTrampoline_28)(id arg0, struct CGPoint arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_28 _1l3utbs_wrapListenerBlock_14v8ia(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_28 weakSelfBlock = nil;
  _ListenerTrampoline_28 strongSelfBlock = [^void(id arg0, struct CGPoint arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14v8ia* args = [[_1l3utbs_BlockArgs_14v8ia alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_28)(void * waiter, id arg0, struct CGPoint arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_28 _1l3utbs_wrapBlockingBlock_14v8ia(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_28, ^void(id arg0, struct CGPoint arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14v8ia* args = [[_1l3utbs_BlockArgs_14v8ia alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14v8ia* args = [[_1l3utbs_BlockArgs_14v8ia alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_mpxix1 : NSObject
@property (copy) id block;
@property int64_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_mpxix1
@end

typedef void  (^_ListenerTrampoline_29)(int64_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_29 _1l3utbs_wrapListenerBlock_mpxix1(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_29 weakSelfBlock = nil;
  _ListenerTrampoline_29 strongSelfBlock = [^void(int64_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_mpxix1* args = [[_1l3utbs_BlockArgs_mpxix1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_29)(void * waiter, int64_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_29 _1l3utbs_wrapBlockingBlock_mpxix1(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_29, ^void(int64_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_mpxix1* args = [[_1l3utbs_BlockArgs_mpxix1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_mpxix1* args = [[_1l3utbs_BlockArgs_mpxix1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_zl28ap : NSObject
@property (copy) id block;
@property struct MIDIEventList * arg0;
@property void * arg1;
@end
@implementation _1l3utbs_BlockArgs_zl28ap
@end

typedef void  (^_ListenerTrampoline_30)(struct MIDIEventList * arg0, void * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_30 _1l3utbs_wrapListenerBlock_zl28ap(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_30 weakSelfBlock = nil;
  _ListenerTrampoline_30 strongSelfBlock = [^void(struct MIDIEventList * arg0, void * arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zl28ap* args = [[_1l3utbs_BlockArgs_zl28ap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_30)(void * waiter, struct MIDIEventList * arg0, void * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_30 _1l3utbs_wrapBlockingBlock_zl28ap(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_30, ^void(struct MIDIEventList * arg0, void * arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zl28ap* args = [[_1l3utbs_BlockArgs_zl28ap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zl28ap* args = [[_1l3utbs_BlockArgs_zl28ap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_9vhxqi : NSObject
@property (copy) id block;
@property struct MIDINotification * arg0;
@end
@implementation _1l3utbs_BlockArgs_9vhxqi
@end

typedef void  (^_ListenerTrampoline_31)(struct MIDINotification * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_31 _1l3utbs_wrapListenerBlock_9vhxqi(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_31 weakSelfBlock = nil;
  _ListenerTrampoline_31 strongSelfBlock = [^void(struct MIDINotification * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_9vhxqi* args = [[_1l3utbs_BlockArgs_9vhxqi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_31)(void * waiter, struct MIDINotification * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_31 _1l3utbs_wrapBlockingBlock_9vhxqi(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_31, ^void(struct MIDINotification * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_9vhxqi* args = [[_1l3utbs_BlockArgs_9vhxqi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_9vhxqi* args = [[_1l3utbs_BlockArgs_9vhxqi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1pb1iof : NSObject
@property (copy) id block;
@property struct MIDIPacketList * arg0;
@property void * arg1;
@end
@implementation _1l3utbs_BlockArgs_1pb1iof
@end

typedef void  (^_ListenerTrampoline_32)(struct MIDIPacketList * arg0, void * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_32 _1l3utbs_wrapListenerBlock_1pb1iof(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_32 weakSelfBlock = nil;
  _ListenerTrampoline_32 strongSelfBlock = [^void(struct MIDIPacketList * arg0, void * arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pb1iof* args = [[_1l3utbs_BlockArgs_1pb1iof alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_32)(void * waiter, struct MIDIPacketList * arg0, void * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_32 _1l3utbs_wrapBlockingBlock_1pb1iof(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_32, ^void(struct MIDIPacketList * arg0, void * arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pb1iof* args = [[_1l3utbs_BlockArgs_1pb1iof alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1pb1iof* args = [[_1l3utbs_BlockArgs_1pb1iof alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1p9ui4q : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property unsigned long arg1;
@property BOOL * arg2;
@end
@implementation _1l3utbs_BlockArgs_1p9ui4q
@end

typedef void  (^_ListenerTrampoline_33)(id arg0, unsigned long arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_33 _1l3utbs_wrapListenerBlock_1p9ui4q(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_33 weakSelfBlock = nil;
  _ListenerTrampoline_33 strongSelfBlock = [^void(id arg0, unsigned long arg1, BOOL * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1p9ui4q* args = [[_1l3utbs_BlockArgs_1p9ui4q alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_33)(void * waiter, id arg0, unsigned long arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_33 _1l3utbs_wrapBlockingBlock_1p9ui4q(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_33, ^void(id arg0, unsigned long arg1, BOOL * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1p9ui4q* args = [[_1l3utbs_BlockArgs_1p9ui4q alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1p9ui4q* args = [[_1l3utbs_BlockArgs_1p9ui4q alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_r8gdi7 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_r8gdi7
@end

typedef void  (^_ListenerTrampoline_34)(id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_34 _1l3utbs_wrapListenerBlock_r8gdi7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_34 weakSelfBlock = nil;
  _ListenerTrampoline_34 strongSelfBlock = [^void(id arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_r8gdi7* args = [[_1l3utbs_BlockArgs_r8gdi7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_34)(void * waiter, id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_34 _1l3utbs_wrapBlockingBlock_r8gdi7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_34, ^void(id arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_r8gdi7* args = [[_1l3utbs_BlockArgs_r8gdi7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_r8gdi7* args = [[_1l3utbs_BlockArgs_r8gdi7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_11l3kq6 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property long arg1;
@property struct CGRect arg2;
@end
@implementation _1l3utbs_BlockArgs_11l3kq6
@end

typedef void  (^_ListenerTrampoline_35)(id arg0, long arg1, struct CGRect arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_35 _1l3utbs_wrapListenerBlock_11l3kq6(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_35 weakSelfBlock = nil;
  _ListenerTrampoline_35 strongSelfBlock = [^void(id arg0, long arg1, struct CGRect arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11l3kq6* args = [[_1l3utbs_BlockArgs_11l3kq6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_35)(void * waiter, id arg0, long arg1, struct CGRect arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_35 _1l3utbs_wrapBlockingBlock_11l3kq6(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_35, ^void(id arg0, long arg1, struct CGRect arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11l3kq6* args = [[_1l3utbs_BlockArgs_11l3kq6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11l3kq6* args = [[_1l3utbs_BlockArgs_11l3kq6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1a22wz : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property struct _NSRange arg1;
@property BOOL * arg2;
@end
@implementation _1l3utbs_BlockArgs_1a22wz
@end

typedef void  (^_ListenerTrampoline_36)(id arg0, struct _NSRange arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_36 _1l3utbs_wrapListenerBlock_1a22wz(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_36 weakSelfBlock = nil;
  _ListenerTrampoline_36 strongSelfBlock = [^void(id arg0, struct _NSRange arg1, BOOL * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a22wz* args = [[_1l3utbs_BlockArgs_1a22wz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_36)(void * waiter, id arg0, struct _NSRange arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_36 _1l3utbs_wrapBlockingBlock_1a22wz(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_36, ^void(id arg0, struct _NSRange arg1, BOOL * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a22wz* args = [[_1l3utbs_BlockArgs_1a22wz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a22wz* args = [[_1l3utbs_BlockArgs_1a22wz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_bqkezo : NSObject
@property (copy) id block;
@property long arg0;
@property struct AUParameterAutomationEvent * arg1;
@end
@implementation _1l3utbs_BlockArgs_bqkezo
@end

typedef void  (^_ListenerTrampoline_37)(long arg0, struct AUParameterAutomationEvent * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_37 _1l3utbs_wrapListenerBlock_bqkezo(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_37 weakSelfBlock = nil;
  _ListenerTrampoline_37 strongSelfBlock = [^void(long arg0, struct AUParameterAutomationEvent * arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bqkezo* args = [[_1l3utbs_BlockArgs_bqkezo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_37)(void * waiter, long arg0, struct AUParameterAutomationEvent * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_37 _1l3utbs_wrapBlockingBlock_bqkezo(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_37, ^void(long arg0, struct AUParameterAutomationEvent * arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bqkezo* args = [[_1l3utbs_BlockArgs_bqkezo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bqkezo* args = [[_1l3utbs_BlockArgs_bqkezo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_6up75b : NSObject
@property (copy) id block;
@property long arg0;
@property struct AURecordedParameterEvent * arg1;
@end
@implementation _1l3utbs_BlockArgs_6up75b
@end

typedef void  (^_ListenerTrampoline_38)(long arg0, struct AURecordedParameterEvent * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_38 _1l3utbs_wrapListenerBlock_6up75b(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_38 weakSelfBlock = nil;
  _ListenerTrampoline_38 strongSelfBlock = [^void(long arg0, struct AURecordedParameterEvent * arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6up75b* args = [[_1l3utbs_BlockArgs_6up75b alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_38)(void * waiter, long arg0, struct AURecordedParameterEvent * arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_38 _1l3utbs_wrapBlockingBlock_6up75b(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_38, ^void(long arg0, struct AURecordedParameterEvent * arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6up75b* args = [[_1l3utbs_BlockArgs_6up75b alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6up75b* args = [[_1l3utbs_BlockArgs_6up75b alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1b3bb6a : NSObject
@property (copy) id block;
@property (copy) id arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_1b3bb6a
@end

typedef void  (^_ListenerTrampoline_39)(id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_39 _1l3utbs_wrapListenerBlock_1b3bb6a(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_39 weakSelfBlock = nil;
  _ListenerTrampoline_39 strongSelfBlock = [^void(id arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1b3bb6a* args = [[_1l3utbs_BlockArgs_1b3bb6a alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_39)(void * waiter, id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_39 _1l3utbs_wrapBlockingBlock_1b3bb6a(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_39, ^void(id arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1b3bb6a* args = [[_1l3utbs_BlockArgs_1b3bb6a alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1b3bb6a* args = [[_1l3utbs_BlockArgs_1b3bb6a alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_lmc3p5 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property struct _NSRange arg1;
@property struct _NSRange arg2;
@property BOOL * arg3;
@end
@implementation _1l3utbs_BlockArgs_lmc3p5
@end

typedef void  (^_ListenerTrampoline_40)(id arg0, struct _NSRange arg1, struct _NSRange arg2, BOOL * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_40 _1l3utbs_wrapListenerBlock_lmc3p5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_40 weakSelfBlock = nil;
  _ListenerTrampoline_40 strongSelfBlock = [^void(id arg0, struct _NSRange arg1, struct _NSRange arg2, BOOL * arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lmc3p5* args = [[_1l3utbs_BlockArgs_lmc3p5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_40)(void * waiter, id arg0, struct _NSRange arg1, struct _NSRange arg2, BOOL * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_40 _1l3utbs_wrapBlockingBlock_lmc3p5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_40, ^void(id arg0, struct _NSRange arg1, struct _NSRange arg2, BOOL * arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lmc3p5* args = [[_1l3utbs_BlockArgs_lmc3p5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lmc3p5* args = [[_1l3utbs_BlockArgs_lmc3p5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_6jvo9y : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property NSMatchingFlags arg1;
@property BOOL * arg2;
@end
@implementation _1l3utbs_BlockArgs_6jvo9y
@end

typedef void  (^_ListenerTrampoline_41)(id arg0, NSMatchingFlags arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_41 _1l3utbs_wrapListenerBlock_6jvo9y(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_41 weakSelfBlock = nil;
  _ListenerTrampoline_41 strongSelfBlock = [^void(id arg0, NSMatchingFlags arg1, BOOL * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6jvo9y* args = [[_1l3utbs_BlockArgs_6jvo9y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_41)(void * waiter, id arg0, NSMatchingFlags arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_41 _1l3utbs_wrapBlockingBlock_6jvo9y(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_41, ^void(id arg0, NSMatchingFlags arg1, BOOL * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6jvo9y* args = [[_1l3utbs_BlockArgs_6jvo9y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6jvo9y* args = [[_1l3utbs_BlockArgs_6jvo9y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_101dho9 : NSObject
@property (copy) id block;
@property unsigned long arg0;
@property double arg1;
@end
@implementation _1l3utbs_BlockArgs_101dho9
@end

typedef void  (^_ListenerTrampoline_42)(unsigned long arg0, double arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_42 _1l3utbs_wrapListenerBlock_101dho9(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_42 weakSelfBlock = nil;
  _ListenerTrampoline_42 strongSelfBlock = [^void(unsigned long arg0, double arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_101dho9* args = [[_1l3utbs_BlockArgs_101dho9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_42)(void * waiter, unsigned long arg0, double arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_42 _1l3utbs_wrapBlockingBlock_101dho9(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_42, ^void(unsigned long arg0, double arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_101dho9* args = [[_1l3utbs_BlockArgs_101dho9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_101dho9* args = [[_1l3utbs_BlockArgs_101dho9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_bfp043 : NSObject
@property (copy) id block;
@property unsigned long arg0;
@property unsigned long arg1;
@end
@implementation _1l3utbs_BlockArgs_bfp043
@end

typedef void  (^_ListenerTrampoline_43)(unsigned long arg0, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_43 _1l3utbs_wrapListenerBlock_bfp043(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_43 weakSelfBlock = nil;
  _ListenerTrampoline_43 strongSelfBlock = [^void(unsigned long arg0, unsigned long arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bfp043* args = [[_1l3utbs_BlockArgs_bfp043 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_43)(void * waiter, unsigned long arg0, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_43 _1l3utbs_wrapBlockingBlock_bfp043(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_43, ^void(unsigned long arg0, unsigned long arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bfp043* args = [[_1l3utbs_BlockArgs_bfp043 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bfp043* args = [[_1l3utbs_BlockArgs_bfp043 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_o762yo : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (copy) id arg1;
@end
@implementation _1l3utbs_BlockArgs_o762yo
@end

typedef void  (^_ListenerTrampoline_44)(id arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_44 _1l3utbs_wrapListenerBlock_o762yo(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_44 weakSelfBlock = nil;
  _ListenerTrampoline_44 strongSelfBlock = [^void(id arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_o762yo* args = [[_1l3utbs_BlockArgs_o762yo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_44)(void * waiter, id arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_44 _1l3utbs_wrapBlockingBlock_o762yo(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_44, ^void(id arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_o762yo* args = [[_1l3utbs_BlockArgs_o762yo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_o762yo* args = [[_1l3utbs_BlockArgs_o762yo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_n8yd09 : NSObject
@property (copy) id block;
@property NSURLSessionAuthChallengeDisposition arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_n8yd09
@end

typedef void  (^_ListenerTrampoline_45)(NSURLSessionAuthChallengeDisposition arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_45 _1l3utbs_wrapListenerBlock_n8yd09(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_45 weakSelfBlock = nil;
  _ListenerTrampoline_45 strongSelfBlock = [^void(NSURLSessionAuthChallengeDisposition arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n8yd09* args = [[_1l3utbs_BlockArgs_n8yd09 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_45)(void * waiter, NSURLSessionAuthChallengeDisposition arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_45 _1l3utbs_wrapBlockingBlock_n8yd09(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_45, ^void(NSURLSessionAuthChallengeDisposition arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n8yd09* args = [[_1l3utbs_BlockArgs_n8yd09 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n8yd09* args = [[_1l3utbs_BlockArgs_n8yd09 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_rnu2c5 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property BOOL arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_rnu2c5
@end

typedef void  (^_ListenerTrampoline_46)(id arg0, BOOL arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_46 _1l3utbs_wrapListenerBlock_rnu2c5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_46 weakSelfBlock = nil;
  _ListenerTrampoline_46 strongSelfBlock = [^void(id arg0, BOOL arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rnu2c5* args = [[_1l3utbs_BlockArgs_rnu2c5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_46)(void * waiter, id arg0, BOOL arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_46 _1l3utbs_wrapBlockingBlock_rnu2c5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_46, ^void(id arg0, BOOL arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rnu2c5* args = [[_1l3utbs_BlockArgs_rnu2c5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rnu2c5* args = [[_1l3utbs_BlockArgs_rnu2c5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1gayj3p : NSObject
@property (copy) id block;
@property int arg0;
@property VTEncodeInfoFlags arg1;
@property struct opaqueCMSampleBuffer * arg2;
@end
@implementation _1l3utbs_BlockArgs_1gayj3p
@end

typedef void  (^_ListenerTrampoline_47)(int arg0, VTEncodeInfoFlags arg1, struct opaqueCMSampleBuffer * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_47 _1l3utbs_wrapListenerBlock_1gayj3p(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_47 weakSelfBlock = nil;
  _ListenerTrampoline_47 strongSelfBlock = [^void(int arg0, VTEncodeInfoFlags arg1, struct opaqueCMSampleBuffer * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gayj3p* args = [[_1l3utbs_BlockArgs_1gayj3p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_47)(void * waiter, int arg0, VTEncodeInfoFlags arg1, struct opaqueCMSampleBuffer * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_47 _1l3utbs_wrapBlockingBlock_1gayj3p(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_47, ^void(int arg0, VTEncodeInfoFlags arg1, struct opaqueCMSampleBuffer * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gayj3p* args = [[_1l3utbs_BlockArgs_1gayj3p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1gayj3p* args = [[_1l3utbs_BlockArgs_1gayj3p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_np5chy : NSObject
@property (copy) id block;
@property PSPDFLogLevel arg0;
@property char * arg1;
@property (copy) id arg2;
@property char * arg3;
@property char * arg4;
@property unsigned long arg5;
@end
@implementation _1l3utbs_BlockArgs_np5chy
@end

typedef void  (^_ListenerTrampoline_48)(PSPDFLogLevel arg0, char * arg1, id arg2, char * arg3, char * arg4, unsigned long arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_48 _1l3utbs_wrapListenerBlock_np5chy(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_48 weakSelfBlock = nil;
  _ListenerTrampoline_48 strongSelfBlock = [^void(PSPDFLogLevel arg0, char * arg1, id arg2, char * arg3, char * arg4, unsigned long arg5) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_np5chy* args = [[_1l3utbs_BlockArgs_np5chy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_48)(void * waiter, PSPDFLogLevel arg0, char * arg1, id arg2, char * arg3, char * arg4, unsigned long arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_48 _1l3utbs_wrapBlockingBlock_np5chy(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_48, ^void(PSPDFLogLevel arg0, char * arg1, id arg2, char * arg3, char * arg4, unsigned long arg5), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_np5chy* args = [[_1l3utbs_BlockArgs_np5chy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_np5chy* args = [[_1l3utbs_BlockArgs_np5chy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_gwxhxt : NSObject
@property (copy) id block;
@property struct __SecTrust * arg0;
@property SecTrustResultType arg1;
@end
@implementation _1l3utbs_BlockArgs_gwxhxt
@end

typedef void  (^_ListenerTrampoline_49)(struct __SecTrust * arg0, SecTrustResultType arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_49 _1l3utbs_wrapListenerBlock_gwxhxt(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_49 weakSelfBlock = nil;
  _ListenerTrampoline_49 strongSelfBlock = [^void(struct __SecTrust * arg0, SecTrustResultType arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gwxhxt* args = [[_1l3utbs_BlockArgs_gwxhxt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_49)(void * waiter, struct __SecTrust * arg0, SecTrustResultType arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_49 _1l3utbs_wrapBlockingBlock_gwxhxt(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_49, ^void(struct __SecTrust * arg0, SecTrustResultType arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gwxhxt* args = [[_1l3utbs_BlockArgs_gwxhxt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gwxhxt* args = [[_1l3utbs_BlockArgs_gwxhxt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_k73ff5 : NSObject
@property (copy) id block;
@property struct __SecTrust * arg0;
@property BOOL arg1;
@property struct __CFError * arg2;
@end
@implementation _1l3utbs_BlockArgs_k73ff5
@end

typedef void  (^_ListenerTrampoline_50)(struct __SecTrust * arg0, BOOL arg1, struct __CFError * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_50 _1l3utbs_wrapListenerBlock_k73ff5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_50 weakSelfBlock = nil;
  _ListenerTrampoline_50 strongSelfBlock = [^void(struct __SecTrust * arg0, BOOL arg1, struct __CFError * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_k73ff5* args = [[_1l3utbs_BlockArgs_k73ff5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_50)(void * waiter, struct __SecTrust * arg0, BOOL arg1, struct __CFError * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_50 _1l3utbs_wrapBlockingBlock_k73ff5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_50, ^void(struct __SecTrust * arg0, BOOL arg1, struct __CFError * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_k73ff5* args = [[_1l3utbs_BlockArgs_k73ff5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_k73ff5* args = [[_1l3utbs_BlockArgs_k73ff5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1cxqo1i : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property struct objc_selector * arg2;
@property UIControlEvents arg3;
@property BOOL * arg4;
@end
@implementation _1l3utbs_BlockArgs_1cxqo1i
@end

typedef void  (^_ListenerTrampoline_51)(id arg0, id arg1, struct objc_selector * arg2, UIControlEvents arg3, BOOL * arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_51 _1l3utbs_wrapListenerBlock_1cxqo1i(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_51 weakSelfBlock = nil;
  _ListenerTrampoline_51 strongSelfBlock = [^void(id arg0, id arg1, struct objc_selector * arg2, UIControlEvents arg3, BOOL * arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1cxqo1i* args = [[_1l3utbs_BlockArgs_1cxqo1i alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_51)(void * waiter, id arg0, id arg1, struct objc_selector * arg2, UIControlEvents arg3, BOOL * arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_51 _1l3utbs_wrapBlockingBlock_1cxqo1i(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_51, ^void(id arg0, id arg1, struct objc_selector * arg2, UIControlEvents arg3, BOOL * arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1cxqo1i* args = [[_1l3utbs_BlockArgs_1cxqo1i alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1cxqo1i* args = [[_1l3utbs_BlockArgs_1cxqo1i alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_6p7ndb : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property BOOL arg1;
@end
@implementation _1l3utbs_BlockArgs_6p7ndb
@end

typedef void  (^_ListenerTrampoline_52)(id arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_52 _1l3utbs_wrapListenerBlock_6p7ndb(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_52 weakSelfBlock = nil;
  _ListenerTrampoline_52 strongSelfBlock = [^void(id arg0, BOOL arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6p7ndb* args = [[_1l3utbs_BlockArgs_6p7ndb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_52)(void * waiter, id arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_52 _1l3utbs_wrapBlockingBlock_6p7ndb(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_52, ^void(id arg0, BOOL arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6p7ndb* args = [[_1l3utbs_BlockArgs_6p7ndb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_6p7ndb* args = [[_1l3utbs_BlockArgs_6p7ndb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_13x5jor : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property BOOL arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_13x5jor
@end

typedef void  (^_ListenerTrampoline_53)(id arg0, BOOL arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_53 _1l3utbs_wrapListenerBlock_13x5jor(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_53 weakSelfBlock = nil;
  _ListenerTrampoline_53 strongSelfBlock = [^void(id arg0, BOOL arg1, id arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13x5jor* args = [[_1l3utbs_BlockArgs_13x5jor alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_53)(void * waiter, id arg0, BOOL arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_53 _1l3utbs_wrapBlockingBlock_13x5jor(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_53, ^void(id arg0, BOOL arg1, id arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13x5jor* args = [[_1l3utbs_BlockArgs_13x5jor alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_13x5jor* args = [[_1l3utbs_BlockArgs_13x5jor alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_18qun1e : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property (copy) id arg2;
@end
@implementation _1l3utbs_BlockArgs_18qun1e
@end

typedef void  (^_ListenerTrampoline_54)(id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_54 _1l3utbs_wrapListenerBlock_18qun1e(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_54 weakSelfBlock = nil;
  _ListenerTrampoline_54 strongSelfBlock = [^void(id arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18qun1e* args = [[_1l3utbs_BlockArgs_18qun1e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_54)(void * waiter, id arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_54 _1l3utbs_wrapBlockingBlock_18qun1e(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_54, ^void(id arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18qun1e* args = [[_1l3utbs_BlockArgs_18qun1e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18qun1e* args = [[_1l3utbs_BlockArgs_18qun1e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_14lvnm2 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property unsigned long arg2;
@property struct CGSize arg3;
@end
@implementation _1l3utbs_BlockArgs_14lvnm2
@end

typedef void  (^_ListenerTrampoline_55)(id arg0, id arg1, unsigned long arg2, struct CGSize arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_55 _1l3utbs_wrapListenerBlock_14lvnm2(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_55 weakSelfBlock = nil;
  _ListenerTrampoline_55 strongSelfBlock = [^void(id arg0, id arg1, unsigned long arg2, struct CGSize arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14lvnm2* args = [[_1l3utbs_BlockArgs_14lvnm2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_55)(void * waiter, id arg0, id arg1, unsigned long arg2, struct CGSize arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_55 _1l3utbs_wrapBlockingBlock_14lvnm2(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_55, ^void(id arg0, id arg1, unsigned long arg2, struct CGSize arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14lvnm2* args = [[_1l3utbs_BlockArgs_14lvnm2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14lvnm2* args = [[_1l3utbs_BlockArgs_14lvnm2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_17t6k8t : NSObject
@property (copy) id block;
@property uint8_t arg0;
@property uint8_t arg1;
@property (strong) id arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_17t6k8t
@end

typedef void  (^_ListenerTrampoline_56)(uint8_t arg0, uint8_t arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_56 _1l3utbs_wrapListenerBlock_17t6k8t(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_56 weakSelfBlock = nil;
  _ListenerTrampoline_56 strongSelfBlock = [^void(uint8_t arg0, uint8_t arg1, id arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17t6k8t* args = [[_1l3utbs_BlockArgs_17t6k8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_56)(void * waiter, uint8_t arg0, uint8_t arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_56 _1l3utbs_wrapBlockingBlock_17t6k8t(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_56, ^void(uint8_t arg0, uint8_t arg1, id arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17t6k8t* args = [[_1l3utbs_BlockArgs_17t6k8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17t6k8t* args = [[_1l3utbs_BlockArgs_17t6k8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1s56lr9 : NSObject
@property (copy) id block;
@property BOOL arg0;
@end
@implementation _1l3utbs_BlockArgs_1s56lr9
@end

typedef void  (^_ListenerTrampoline_57)(BOOL arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_57 _1l3utbs_wrapListenerBlock_1s56lr9(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_57 weakSelfBlock = nil;
  _ListenerTrampoline_57 strongSelfBlock = [^void(BOOL arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1s56lr9* args = [[_1l3utbs_BlockArgs_1s56lr9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_57)(void * waiter, BOOL arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_57 _1l3utbs_wrapBlockingBlock_1s56lr9(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_57, ^void(BOOL arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1s56lr9* args = [[_1l3utbs_BlockArgs_1s56lr9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1s56lr9* args = [[_1l3utbs_BlockArgs_1s56lr9 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_hk7n97 : NSObject
@property (copy) id block;
@property BOOL arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_hk7n97
@end

typedef void  (^_ListenerTrampoline_58)(BOOL arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_58 _1l3utbs_wrapListenerBlock_hk7n97(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_58 weakSelfBlock = nil;
  _ListenerTrampoline_58 strongSelfBlock = [^void(BOOL arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_hk7n97* args = [[_1l3utbs_BlockArgs_hk7n97 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_58)(void * waiter, BOOL arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_58 _1l3utbs_wrapBlockingBlock_hk7n97(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_58, ^void(BOOL arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_hk7n97* args = [[_1l3utbs_BlockArgs_hk7n97 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_hk7n97* args = [[_1l3utbs_BlockArgs_hk7n97 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_n4nbpt : NSObject
@property (copy) id block;
@property BOOL arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_n4nbpt
@end

typedef void  (^_ListenerTrampoline_59)(BOOL arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_59 _1l3utbs_wrapListenerBlock_n4nbpt(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_59 weakSelfBlock = nil;
  _ListenerTrampoline_59 strongSelfBlock = [^void(BOOL arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n4nbpt* args = [[_1l3utbs_BlockArgs_n4nbpt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_59)(void * waiter, BOOL arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_59 _1l3utbs_wrapBlockingBlock_n4nbpt(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_59, ^void(BOOL arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n4nbpt* args = [[_1l3utbs_BlockArgs_n4nbpt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_n4nbpt* args = [[_1l3utbs_BlockArgs_n4nbpt alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_14iqu8t : NSObject
@property (copy) id block;
@property BOOL arg0;
@property BOOL arg1;
@end
@implementation _1l3utbs_BlockArgs_14iqu8t
@end

typedef void  (^_ListenerTrampoline_60)(BOOL arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_60 _1l3utbs_wrapListenerBlock_14iqu8t(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_60 weakSelfBlock = nil;
  _ListenerTrampoline_60 strongSelfBlock = [^void(BOOL arg0, BOOL arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14iqu8t* args = [[_1l3utbs_BlockArgs_14iqu8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_60)(void * waiter, BOOL arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_60 _1l3utbs_wrapBlockingBlock_14iqu8t(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_60, ^void(BOOL arg0, BOOL arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14iqu8t* args = [[_1l3utbs_BlockArgs_14iqu8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_14iqu8t* args = [[_1l3utbs_BlockArgs_14iqu8t alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_og5b6y : NSObject
@property (copy) id block;
@property BOOL arg0;
@property (strong) id arg1;
@property int arg2;
@end
@implementation _1l3utbs_BlockArgs_og5b6y
@end

typedef void  (^_ListenerTrampoline_61)(BOOL arg0, id arg1, int arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_61 _1l3utbs_wrapListenerBlock_og5b6y(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_61 weakSelfBlock = nil;
  _ListenerTrampoline_61 strongSelfBlock = [^void(BOOL arg0, id arg1, int arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_og5b6y* args = [[_1l3utbs_BlockArgs_og5b6y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_61)(void * waiter, BOOL arg0, id arg1, int arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_61 _1l3utbs_wrapBlockingBlock_og5b6y(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_61, ^void(BOOL arg0, id arg1, int arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_og5b6y* args = [[_1l3utbs_BlockArgs_og5b6y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_og5b6y* args = [[_1l3utbs_BlockArgs_og5b6y alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1lhy15d : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_1lhy15d
@end

typedef void  (^_ListenerTrampoline_62)(id arg0, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_62 _1l3utbs_wrapListenerBlock_1lhy15d(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_62 weakSelfBlock = nil;
  _ListenerTrampoline_62 strongSelfBlock = [^void(id arg0, id arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lhy15d* args = [[_1l3utbs_BlockArgs_1lhy15d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_62)(void * waiter, id arg0, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_62 _1l3utbs_wrapBlockingBlock_1lhy15d(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_62, ^void(id arg0, id arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lhy15d* args = [[_1l3utbs_BlockArgs_1lhy15d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lhy15d* args = [[_1l3utbs_BlockArgs_1lhy15d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_pppu4n : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property BOOL arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_pppu4n
@end

typedef void  (^_ListenerTrampoline_63)(id arg0, id arg1, BOOL arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_63 _1l3utbs_wrapListenerBlock_pppu4n(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_63 weakSelfBlock = nil;
  _ListenerTrampoline_63 strongSelfBlock = [^void(id arg0, id arg1, BOOL arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pppu4n* args = [[_1l3utbs_BlockArgs_pppu4n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_63)(void * waiter, id arg0, id arg1, BOOL arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_63 _1l3utbs_wrapBlockingBlock_pppu4n(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_63, ^void(id arg0, id arg1, BOOL arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pppu4n* args = [[_1l3utbs_BlockArgs_pppu4n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pppu4n* args = [[_1l3utbs_BlockArgs_pppu4n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1r7ue5f : NSObject
@property (copy) id block;
@property char * arg0;
@end
@implementation _1l3utbs_BlockArgs_1r7ue5f
@end

typedef void  (^_ListenerTrampoline_64)(char * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_64 _1l3utbs_wrapListenerBlock_1r7ue5f(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_64 weakSelfBlock = nil;
  _ListenerTrampoline_64 strongSelfBlock = [^void(char * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1r7ue5f* args = [[_1l3utbs_BlockArgs_1r7ue5f alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_64)(void * waiter, char * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_64 _1l3utbs_wrapBlockingBlock_1r7ue5f(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_64, ^void(char * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1r7ue5f* args = [[_1l3utbs_BlockArgs_1r7ue5f alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1r7ue5f* args = [[_1l3utbs_BlockArgs_1r7ue5f alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_11t2oft : NSObject
@property (copy) id block;
@property size_t arg0;
@property struct CGImage * arg1;
@property BOOL * arg2;
@end
@implementation _1l3utbs_BlockArgs_11t2oft
@end

typedef void  (^_ListenerTrampoline_65)(size_t arg0, struct CGImage * arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_65 _1l3utbs_wrapListenerBlock_11t2oft(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_65 weakSelfBlock = nil;
  _ListenerTrampoline_65 strongSelfBlock = [^void(size_t arg0, struct CGImage * arg1, BOOL * arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11t2oft* args = [[_1l3utbs_BlockArgs_11t2oft alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_65)(void * waiter, size_t arg0, struct CGImage * arg1, BOOL * arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_65 _1l3utbs_wrapBlockingBlock_11t2oft(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_65, ^void(size_t arg0, struct CGImage * arg1, BOOL * arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11t2oft* args = [[_1l3utbs_BlockArgs_11t2oft alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_11t2oft* args = [[_1l3utbs_BlockArgs_11t2oft alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_ovsamd : NSObject
@property (copy) id block;
@property void * arg0;
@end
@implementation _1l3utbs_BlockArgs_ovsamd
@end

typedef void  (^_ListenerTrampoline_66)(void * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_66 _1l3utbs_wrapListenerBlock_ovsamd(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_66 weakSelfBlock = nil;
  _ListenerTrampoline_66 strongSelfBlock = [^void(void * arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ovsamd* args = [[_1l3utbs_BlockArgs_ovsamd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_66)(void * waiter, void * arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_66 _1l3utbs_wrapBlockingBlock_ovsamd(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_66, ^void(void * arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ovsamd* args = [[_1l3utbs_BlockArgs_ovsamd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ovsamd* args = [[_1l3utbs_BlockArgs_ovsamd alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_85)(void * sel);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_ovsamd(id target, void * sel) {
  return ((_ProtocolTrampoline_85)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_f167m6 : NSObject
@property (copy) id block;
@property (strong) id arg0;
@end
@implementation _1l3utbs_BlockArgs_f167m6
@end

typedef void  (^_ListenerTrampoline_67)(id arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_67 _1l3utbs_wrapListenerBlock_f167m6(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_67 weakSelfBlock = nil;
  _ListenerTrampoline_67 strongSelfBlock = [^void(id arg0) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_f167m6* args = [[_1l3utbs_BlockArgs_f167m6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_67)(void * waiter, id arg0);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_67 _1l3utbs_wrapBlockingBlock_f167m6(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_67, ^void(id arg0), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_f167m6* args = [[_1l3utbs_BlockArgs_f167m6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_f167m6* args = [[_1l3utbs_BlockArgs_f167m6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1m1m78d : NSObject
@property (copy) id block;
@property void * arg0;
@property struct AudioUnitEvent * arg1;
@property unsigned long long arg2;
@property float arg3;
@end
@implementation _1l3utbs_BlockArgs_1m1m78d
@end

typedef void  (^_ListenerTrampoline_68)(void * arg0, struct AudioUnitEvent * arg1, unsigned long long arg2, float arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_68 _1l3utbs_wrapListenerBlock_1m1m78d(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_68 weakSelfBlock = nil;
  _ListenerTrampoline_68 strongSelfBlock = [^void(void * arg0, struct AudioUnitEvent * arg1, unsigned long long arg2, float arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1m1m78d* args = [[_1l3utbs_BlockArgs_1m1m78d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_68)(void * waiter, void * arg0, struct AudioUnitEvent * arg1, unsigned long long arg2, float arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_68 _1l3utbs_wrapBlockingBlock_1m1m78d(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_68, ^void(void * arg0, struct AudioUnitEvent * arg1, unsigned long long arg2, float arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1m1m78d* args = [[_1l3utbs_BlockArgs_1m1m78d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1m1m78d* args = [[_1l3utbs_BlockArgs_1m1m78d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1e9x4g1 : NSObject
@property (copy) id block;
@property void * arg0;
@property struct AudioUnitParameter * arg1;
@property float arg2;
@end
@implementation _1l3utbs_BlockArgs_1e9x4g1
@end

typedef void  (^_ListenerTrampoline_69)(void * arg0, struct AudioUnitParameter * arg1, float arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_69 _1l3utbs_wrapListenerBlock_1e9x4g1(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_69 weakSelfBlock = nil;
  _ListenerTrampoline_69 strongSelfBlock = [^void(void * arg0, struct AudioUnitParameter * arg1, float arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e9x4g1* args = [[_1l3utbs_BlockArgs_1e9x4g1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_69)(void * waiter, void * arg0, struct AudioUnitParameter * arg1, float arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_69 _1l3utbs_wrapBlockingBlock_1e9x4g1(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_69, ^void(void * arg0, struct AudioUnitParameter * arg1, float arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e9x4g1* args = [[_1l3utbs_BlockArgs_1e9x4g1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e9x4g1* args = [[_1l3utbs_BlockArgs_1e9x4g1 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1fvj1hi : NSObject
@property (copy) id block;
@property void * arg0;
@property struct CGContext * arg1;
@property struct CGRect arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_1fvj1hi
@end

typedef void  (^_ListenerTrampoline_70)(void * arg0, struct CGContext * arg1, struct CGRect arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_70 _1l3utbs_wrapListenerBlock_1fvj1hi(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_70 weakSelfBlock = nil;
  _ListenerTrampoline_70 strongSelfBlock = [^void(void * arg0, struct CGContext * arg1, struct CGRect arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1fvj1hi* args = [[_1l3utbs_BlockArgs_1fvj1hi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_70)(void * waiter, void * arg0, struct CGContext * arg1, struct CGRect arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_70 _1l3utbs_wrapBlockingBlock_1fvj1hi(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_70, ^void(void * arg0, struct CGContext * arg1, struct CGRect arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1fvj1hi* args = [[_1l3utbs_BlockArgs_1fvj1hi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1fvj1hi* args = [[_1l3utbs_BlockArgs_1fvj1hi alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_86)(void * sel, struct CGContext * arg1, struct CGRect arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1fvj1hi(id target, void * sel, struct CGContext * arg1, struct CGRect arg2, id arg3) {
  return ((_ProtocolTrampoline_86)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_18sfmo2 : NSObject
@property (copy) id block;
@property void * arg0;
@property double arg1;
@end
@implementation _1l3utbs_BlockArgs_18sfmo2
@end

typedef void  (^_ListenerTrampoline_71)(void * arg0, double arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_71 _1l3utbs_wrapListenerBlock_18sfmo2(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_71 weakSelfBlock = nil;
  _ListenerTrampoline_71 strongSelfBlock = [^void(void * arg0, double arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18sfmo2* args = [[_1l3utbs_BlockArgs_18sfmo2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_71)(void * waiter, void * arg0, double arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_71 _1l3utbs_wrapBlockingBlock_18sfmo2(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_71, ^void(void * arg0, double arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18sfmo2* args = [[_1l3utbs_BlockArgs_18sfmo2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18sfmo2* args = [[_1l3utbs_BlockArgs_18sfmo2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_87)(void * sel, double arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_18sfmo2(id target, void * sel, double arg1) {
  return ((_ProtocolTrampoline_87)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1bktu2 : NSObject
@property (copy) id block;
@property void * arg0;
@property struct CGPoint arg1;
@end
@implementation _1l3utbs_BlockArgs_1bktu2
@end

typedef void  (^_ListenerTrampoline_72)(void * arg0, struct CGPoint arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_72 _1l3utbs_wrapListenerBlock_1bktu2(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_72 weakSelfBlock = nil;
  _ListenerTrampoline_72 strongSelfBlock = [^void(void * arg0, struct CGPoint arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1bktu2* args = [[_1l3utbs_BlockArgs_1bktu2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_72)(void * waiter, void * arg0, struct CGPoint arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_72 _1l3utbs_wrapBlockingBlock_1bktu2(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_72, ^void(void * arg0, struct CGPoint arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1bktu2* args = [[_1l3utbs_BlockArgs_1bktu2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1bktu2* args = [[_1l3utbs_BlockArgs_1bktu2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_88)(void * sel, struct CGPoint arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1bktu2(id target, void * sel, struct CGPoint arg1) {
  return ((_ProtocolTrampoline_88)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1e49sma : NSObject
@property (copy) id block;
@property void * arg0;
@property struct CGRect arg1;
@end
@implementation _1l3utbs_BlockArgs_1e49sma
@end

typedef void  (^_ListenerTrampoline_73)(void * arg0, struct CGRect arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_73 _1l3utbs_wrapListenerBlock_1e49sma(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_73 weakSelfBlock = nil;
  _ListenerTrampoline_73 strongSelfBlock = [^void(void * arg0, struct CGRect arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e49sma* args = [[_1l3utbs_BlockArgs_1e49sma alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_73)(void * waiter, void * arg0, struct CGRect arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_73 _1l3utbs_wrapBlockingBlock_1e49sma(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_73, ^void(void * arg0, struct CGRect arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e49sma* args = [[_1l3utbs_BlockArgs_1e49sma alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1e49sma* args = [[_1l3utbs_BlockArgs_1e49sma alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_89)(void * sel, struct CGRect arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1e49sma(id target, void * sel, struct CGRect arg1) {
  return ((_ProtocolTrampoline_89)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1rn6eap : NSObject
@property (copy) id block;
@property void * arg0;
@property struct CGSize arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_1rn6eap
@end

typedef void  (^_ListenerTrampoline_74)(void * arg0, struct CGSize arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_74 _1l3utbs_wrapListenerBlock_1rn6eap(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_74 weakSelfBlock = nil;
  _ListenerTrampoline_74 strongSelfBlock = [^void(void * arg0, struct CGSize arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1rn6eap* args = [[_1l3utbs_BlockArgs_1rn6eap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_74)(void * waiter, void * arg0, struct CGSize arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_74 _1l3utbs_wrapBlockingBlock_1rn6eap(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_74, ^void(void * arg0, struct CGSize arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1rn6eap* args = [[_1l3utbs_BlockArgs_1rn6eap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1rn6eap* args = [[_1l3utbs_BlockArgs_1rn6eap alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_90)(void * sel, struct CGSize arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1rn6eap(id target, void * sel, struct CGSize arg1, id arg2) {
  return ((_ProtocolTrampoline_90)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_18v1jvf : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_18v1jvf
@end

typedef void  (^_ListenerTrampoline_75)(void * arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_75 _1l3utbs_wrapListenerBlock_18v1jvf(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_75 weakSelfBlock = nil;
  _ListenerTrampoline_75 strongSelfBlock = [^void(void * arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18v1jvf* args = [[_1l3utbs_BlockArgs_18v1jvf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_75)(void * waiter, void * arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_75 _1l3utbs_wrapBlockingBlock_18v1jvf(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_75, ^void(void * arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18v1jvf* args = [[_1l3utbs_BlockArgs_18v1jvf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_18v1jvf* args = [[_1l3utbs_BlockArgs_18v1jvf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_91)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_18v1jvf(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_91)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1tz5yf : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_1tz5yf
@end

typedef void  (^_ListenerTrampoline_76)(void * arg0, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_76 _1l3utbs_wrapListenerBlock_1tz5yf(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_76 weakSelfBlock = nil;
  _ListenerTrampoline_76 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1tz5yf* args = [[_1l3utbs_BlockArgs_1tz5yf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_76)(void * waiter, void * arg0, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_76 _1l3utbs_wrapBlockingBlock_1tz5yf(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_76, ^void(void * arg0, id arg1, id arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1tz5yf* args = [[_1l3utbs_BlockArgs_1tz5yf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1tz5yf* args = [[_1l3utbs_BlockArgs_1tz5yf alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_92)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1tz5yf(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_92)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_zzthnb : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_zzthnb
@end

typedef void  (^_ListenerTrampoline_77)(void * arg0, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_77 _1l3utbs_wrapListenerBlock_zzthnb(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_77 weakSelfBlock = nil;
  _ListenerTrampoline_77 strongSelfBlock = [^void(void * arg0, id arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zzthnb* args = [[_1l3utbs_BlockArgs_zzthnb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_77)(void * waiter, void * arg0, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_77 _1l3utbs_wrapBlockingBlock_zzthnb(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_77, ^void(void * arg0, id arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zzthnb* args = [[_1l3utbs_BlockArgs_zzthnb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zzthnb* args = [[_1l3utbs_BlockArgs_zzthnb alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_93)(void * sel, id arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_zzthnb(id target, void * sel, id arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_93)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_jk1ljc : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (copy) id arg2;
@end
@implementation _1l3utbs_BlockArgs_jk1ljc
@end

typedef void  (^_ListenerTrampoline_78)(void * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_78 _1l3utbs_wrapListenerBlock_jk1ljc(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_78 weakSelfBlock = nil;
  _ListenerTrampoline_78 strongSelfBlock = [^void(void * arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_jk1ljc* args = [[_1l3utbs_BlockArgs_jk1ljc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_78)(void * waiter, void * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_78 _1l3utbs_wrapBlockingBlock_jk1ljc(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_78, ^void(void * arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_jk1ljc* args = [[_1l3utbs_BlockArgs_jk1ljc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_jk1ljc* args = [[_1l3utbs_BlockArgs_jk1ljc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_94)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_jk1ljc(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_94)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_bklti2 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (copy) id arg3;
@end
@implementation _1l3utbs_BlockArgs_bklti2
@end

typedef void  (^_ListenerTrampoline_79)(void * arg0, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_79 _1l3utbs_wrapListenerBlock_bklti2(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_79 weakSelfBlock = nil;
  _ListenerTrampoline_79 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bklti2* args = [[_1l3utbs_BlockArgs_bklti2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_79)(void * waiter, void * arg0, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_79 _1l3utbs_wrapBlockingBlock_bklti2(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_79, ^void(void * arg0, id arg1, id arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bklti2* args = [[_1l3utbs_BlockArgs_bklti2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_bklti2* args = [[_1l3utbs_BlockArgs_bklti2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_95)(void * sel, id arg1, id arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_bklti2(id target, void * sel, id arg1, id arg2, id arg3) {
  return ((_ProtocolTrampoline_95)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_494ibn : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property BOOL arg4;
@end
@implementation _1l3utbs_BlockArgs_494ibn
@end

typedef void  (^_ListenerTrampoline_80)(void * arg0, id arg1, id arg2, id arg3, BOOL arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_80 _1l3utbs_wrapListenerBlock_494ibn(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_80 weakSelfBlock = nil;
  _ListenerTrampoline_80 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, BOOL arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_494ibn* args = [[_1l3utbs_BlockArgs_494ibn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_80)(void * waiter, void * arg0, id arg1, id arg2, id arg3, BOOL arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_80 _1l3utbs_wrapBlockingBlock_494ibn(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_80, ^void(void * arg0, id arg1, id arg2, id arg3, BOOL arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_494ibn* args = [[_1l3utbs_BlockArgs_494ibn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_494ibn* args = [[_1l3utbs_BlockArgs_494ibn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_96)(void * sel, id arg1, id arg2, id arg3, BOOL arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_494ibn(id target, void * sel, id arg1, id arg2, id arg3, BOOL arg4) {
  return ((_ProtocolTrampoline_96)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_zuf90e : NSObject
@property (copy) id block;
@property void * arg0;
@property unsigned long arg1;
@end
@implementation _1l3utbs_BlockArgs_zuf90e
@end

typedef void  (^_ListenerTrampoline_81)(void * arg0, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_81 _1l3utbs_wrapListenerBlock_zuf90e(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_81 weakSelfBlock = nil;
  _ListenerTrampoline_81 strongSelfBlock = [^void(void * arg0, unsigned long arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zuf90e* args = [[_1l3utbs_BlockArgs_zuf90e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_81)(void * waiter, void * arg0, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_81 _1l3utbs_wrapBlockingBlock_zuf90e(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_81, ^void(void * arg0, unsigned long arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zuf90e* args = [[_1l3utbs_BlockArgs_zuf90e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_zuf90e* args = [[_1l3utbs_BlockArgs_zuf90e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_97)(void * sel, unsigned long arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_zuf90e(id target, void * sel, unsigned long arg1) {
  return ((_ProtocolTrampoline_97)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_rv6ady : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property (strong) id arg4;
@property BOOL arg5;
@property (strong) id arg6;
@end
@implementation _1l3utbs_BlockArgs_rv6ady
@end

typedef void  (^_ListenerTrampoline_82)(void * arg0, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_82 _1l3utbs_wrapListenerBlock_rv6ady(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_82 weakSelfBlock = nil;
  _ListenerTrampoline_82 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rv6ady* args = [[_1l3utbs_BlockArgs_rv6ady alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      args.arg6 = arg6;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_82)(void * waiter, void * arg0, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_82 _1l3utbs_wrapBlockingBlock_rv6ady(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_82, ^void(void * arg0, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rv6ady* args = [[_1l3utbs_BlockArgs_rv6ady alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      args.arg6 = arg6;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rv6ady* args = [[_1l3utbs_BlockArgs_rv6ady alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      args.arg6 = arg6;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_98)(void * sel, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_rv6ady(id target, void * sel, id arg1, id arg2, id arg3, id arg4, BOOL arg5, id arg6) {
  return ((_ProtocolTrampoline_98)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5, arg6);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_fjrv01 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@end
@implementation _1l3utbs_BlockArgs_fjrv01
@end

typedef void  (^_ListenerTrampoline_83)(void * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_83 _1l3utbs_wrapListenerBlock_fjrv01(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_83 weakSelfBlock = nil;
  _ListenerTrampoline_83 strongSelfBlock = [^void(void * arg0, id arg1, id arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fjrv01* args = [[_1l3utbs_BlockArgs_fjrv01 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_83)(void * waiter, void * arg0, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_83 _1l3utbs_wrapBlockingBlock_fjrv01(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_83, ^void(void * arg0, id arg1, id arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fjrv01* args = [[_1l3utbs_BlockArgs_fjrv01 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_fjrv01* args = [[_1l3utbs_BlockArgs_fjrv01 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_99)(void * sel, id arg1, id arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_fjrv01(id target, void * sel, id arg1, id arg2) {
  return ((_ProtocolTrampoline_99)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_m09tr7 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property (strong) id arg4;
@property (strong) id arg5;
@end
@implementation _1l3utbs_BlockArgs_m09tr7
@end

typedef void  (^_ListenerTrampoline_84)(void * arg0, id arg1, id arg2, id arg3, id arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_84 _1l3utbs_wrapListenerBlock_m09tr7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_84 weakSelfBlock = nil;
  _ListenerTrampoline_84 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, id arg4, id arg5) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m09tr7* args = [[_1l3utbs_BlockArgs_m09tr7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_84)(void * waiter, void * arg0, id arg1, id arg2, id arg3, id arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_84 _1l3utbs_wrapBlockingBlock_m09tr7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_84, ^void(void * arg0, id arg1, id arg2, id arg3, id arg4, id arg5), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m09tr7* args = [[_1l3utbs_BlockArgs_m09tr7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m09tr7* args = [[_1l3utbs_BlockArgs_m09tr7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_100)(void * sel, id arg1, id arg2, id arg3, id arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_m09tr7(id target, void * sel, id arg1, id arg2, id arg3, id arg4, id arg5) {
  return ((_ProtocolTrampoline_100)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1hjmvoz : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property BOOL arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_1hjmvoz
@end

typedef void  (^_ListenerTrampoline_85)(void * arg0, id arg1, BOOL arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_85 _1l3utbs_wrapListenerBlock_1hjmvoz(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_85 weakSelfBlock = nil;
  _ListenerTrampoline_85 strongSelfBlock = [^void(void * arg0, id arg1, BOOL arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hjmvoz* args = [[_1l3utbs_BlockArgs_1hjmvoz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_85)(void * waiter, void * arg0, id arg1, BOOL arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_85 _1l3utbs_wrapBlockingBlock_1hjmvoz(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_85, ^void(void * arg0, id arg1, BOOL arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hjmvoz* args = [[_1l3utbs_BlockArgs_1hjmvoz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1hjmvoz* args = [[_1l3utbs_BlockArgs_1hjmvoz alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_101)(void * sel, id arg1, BOOL arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1hjmvoz(id target, void * sel, id arg1, BOOL arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_101)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_gw0ghs : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFAnnotationZIndexMove arg2;
@end
@implementation _1l3utbs_BlockArgs_gw0ghs
@end

typedef void  (^_ListenerTrampoline_86)(void * arg0, id arg1, PSPDFAnnotationZIndexMove arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_86 _1l3utbs_wrapListenerBlock_gw0ghs(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_86 weakSelfBlock = nil;
  _ListenerTrampoline_86 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFAnnotationZIndexMove arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gw0ghs* args = [[_1l3utbs_BlockArgs_gw0ghs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_86)(void * waiter, void * arg0, id arg1, PSPDFAnnotationZIndexMove arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_86 _1l3utbs_wrapBlockingBlock_gw0ghs(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_86, ^void(void * arg0, id arg1, PSPDFAnnotationZIndexMove arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gw0ghs* args = [[_1l3utbs_BlockArgs_gw0ghs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gw0ghs* args = [[_1l3utbs_BlockArgs_gw0ghs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_102)(void * sel, id arg1, PSPDFAnnotationZIndexMove arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_gw0ghs(id target, void * sel, id arg1, PSPDFAnnotationZIndexMove arg2) {
  return ((_ProtocolTrampoline_102)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_8acz2h : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_8acz2h
@end

typedef void  (^_ListenerTrampoline_87)(void * arg0, id arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_87 _1l3utbs_wrapListenerBlock_8acz2h(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_87 weakSelfBlock = nil;
  _ListenerTrampoline_87 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8acz2h* args = [[_1l3utbs_BlockArgs_8acz2h alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_87)(void * waiter, void * arg0, id arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_87 _1l3utbs_wrapBlockingBlock_8acz2h(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_87, ^void(void * arg0, id arg1, id arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8acz2h* args = [[_1l3utbs_BlockArgs_8acz2h alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8acz2h* args = [[_1l3utbs_BlockArgs_8acz2h alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_103)(void * sel, id arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_8acz2h(id target, void * sel, id arg1, id arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_103)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_wy9lus : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property unsigned long arg2;
@end
@implementation _1l3utbs_BlockArgs_wy9lus
@end

typedef void  (^_ListenerTrampoline_88)(void * arg0, id arg1, unsigned long arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_88 _1l3utbs_wrapListenerBlock_wy9lus(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_88 weakSelfBlock = nil;
  _ListenerTrampoline_88 strongSelfBlock = [^void(void * arg0, id arg1, unsigned long arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wy9lus* args = [[_1l3utbs_BlockArgs_wy9lus alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_88)(void * waiter, void * arg0, id arg1, unsigned long arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_88 _1l3utbs_wrapBlockingBlock_wy9lus(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_88, ^void(void * arg0, id arg1, unsigned long arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wy9lus* args = [[_1l3utbs_BlockArgs_wy9lus alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wy9lus* args = [[_1l3utbs_BlockArgs_wy9lus alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_104)(void * sel, id arg1, unsigned long arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_wy9lus(id target, void * sel, id arg1, unsigned long arg2) {
  return ((_ProtocolTrampoline_104)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1lom84x : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFControllerState arg1;
@property (strong) id arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_1lom84x
@end

typedef void  (^_ListenerTrampoline_89)(void * arg0, PSPDFControllerState arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_89 _1l3utbs_wrapListenerBlock_1lom84x(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_89 weakSelfBlock = nil;
  _ListenerTrampoline_89 strongSelfBlock = [^void(void * arg0, PSPDFControllerState arg1, id arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lom84x* args = [[_1l3utbs_BlockArgs_1lom84x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_89)(void * waiter, void * arg0, PSPDFControllerState arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_89 _1l3utbs_wrapBlockingBlock_1lom84x(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_89, ^void(void * arg0, PSPDFControllerState arg1, id arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lom84x* args = [[_1l3utbs_BlockArgs_1lom84x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1lom84x* args = [[_1l3utbs_BlockArgs_1lom84x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_105)(void * sel, PSPDFControllerState arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1lom84x(id target, void * sel, PSPDFControllerState arg1, id arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_105)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_ew6byw : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property unsigned long arg3;
@property (strong) id arg4;
@end
@implementation _1l3utbs_BlockArgs_ew6byw
@end

typedef void  (^_ListenerTrampoline_90)(void * arg0, id arg1, id arg2, unsigned long arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_90 _1l3utbs_wrapListenerBlock_ew6byw(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_90 weakSelfBlock = nil;
  _ListenerTrampoline_90 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, unsigned long arg3, id arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ew6byw* args = [[_1l3utbs_BlockArgs_ew6byw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_90)(void * waiter, void * arg0, id arg1, id arg2, unsigned long arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_90 _1l3utbs_wrapBlockingBlock_ew6byw(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_90, ^void(void * arg0, id arg1, id arg2, unsigned long arg3, id arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ew6byw* args = [[_1l3utbs_BlockArgs_ew6byw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ew6byw* args = [[_1l3utbs_BlockArgs_ew6byw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_106)(void * sel, id arg1, id arg2, unsigned long arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_ew6byw(id target, void * sel, id arg1, id arg2, unsigned long arg3, id arg4) {
  return ((_ProtocolTrampoline_106)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_ve6f9k : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property double arg2;
@end
@implementation _1l3utbs_BlockArgs_ve6f9k
@end

typedef void  (^_ListenerTrampoline_91)(void * arg0, id arg1, double arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_91 _1l3utbs_wrapListenerBlock_ve6f9k(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_91 weakSelfBlock = nil;
  _ListenerTrampoline_91 strongSelfBlock = [^void(void * arg0, id arg1, double arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ve6f9k* args = [[_1l3utbs_BlockArgs_ve6f9k alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_91)(void * waiter, void * arg0, id arg1, double arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_91 _1l3utbs_wrapBlockingBlock_ve6f9k(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_91, ^void(void * arg0, id arg1, double arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ve6f9k* args = [[_1l3utbs_BlockArgs_ve6f9k alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ve6f9k* args = [[_1l3utbs_BlockArgs_ve6f9k alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_107)(void * sel, id arg1, double arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_ve6f9k(id target, void * sel, id arg1, double arg2) {
  return ((_ProtocolTrampoline_107)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_8jfq1p : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property (strong) id arg4;
@end
@implementation _1l3utbs_BlockArgs_8jfq1p
@end

typedef void  (^_ListenerTrampoline_92)(void * arg0, id arg1, id arg2, id arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_92 _1l3utbs_wrapListenerBlock_8jfq1p(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_92 weakSelfBlock = nil;
  _ListenerTrampoline_92 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, id arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8jfq1p* args = [[_1l3utbs_BlockArgs_8jfq1p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_92)(void * waiter, void * arg0, id arg1, id arg2, id arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_92 _1l3utbs_wrapBlockingBlock_8jfq1p(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_92, ^void(void * arg0, id arg1, id arg2, id arg3, id arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8jfq1p* args = [[_1l3utbs_BlockArgs_8jfq1p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_8jfq1p* args = [[_1l3utbs_BlockArgs_8jfq1p alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_108)(void * sel, id arg1, id arg2, id arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_8jfq1p(id target, void * sel, id arg1, id arg2, id arg3, id arg4) {
  return ((_ProtocolTrampoline_108)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_gf1af3 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFDocumentSharingStep arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_gf1af3
@end

typedef void  (^_ListenerTrampoline_93)(void * arg0, id arg1, PSPDFDocumentSharingStep arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_93 _1l3utbs_wrapListenerBlock_gf1af3(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_93 weakSelfBlock = nil;
  _ListenerTrampoline_93 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFDocumentSharingStep arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gf1af3* args = [[_1l3utbs_BlockArgs_gf1af3 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_93)(void * waiter, void * arg0, id arg1, PSPDFDocumentSharingStep arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_93 _1l3utbs_wrapBlockingBlock_gf1af3(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_93, ^void(void * arg0, id arg1, PSPDFDocumentSharingStep arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gf1af3* args = [[_1l3utbs_BlockArgs_gf1af3 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gf1af3* args = [[_1l3utbs_BlockArgs_gf1af3 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_109)(void * sel, id arg1, PSPDFDocumentSharingStep arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_gf1af3(id target, void * sel, id arg1, PSPDFDocumentSharingStep arg2, id arg3) {
  return ((_ProtocolTrampoline_109)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_17oxmfy : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property double arg2;
@property long arg3;
@end
@implementation _1l3utbs_BlockArgs_17oxmfy
@end

typedef void  (^_ListenerTrampoline_94)(void * arg0, id arg1, double arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_94 _1l3utbs_wrapListenerBlock_17oxmfy(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_94 weakSelfBlock = nil;
  _ListenerTrampoline_94 strongSelfBlock = [^void(void * arg0, id arg1, double arg2, long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17oxmfy* args = [[_1l3utbs_BlockArgs_17oxmfy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_94)(void * waiter, void * arg0, id arg1, double arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_94 _1l3utbs_wrapBlockingBlock_17oxmfy(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_94, ^void(void * arg0, id arg1, double arg2, long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17oxmfy* args = [[_1l3utbs_BlockArgs_17oxmfy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_17oxmfy* args = [[_1l3utbs_BlockArgs_17oxmfy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_110)(void * sel, id arg1, double arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_17oxmfy(id target, void * sel, id arg1, double arg2, long arg3) {
  return ((_ProtocolTrampoline_110)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1wp3it5 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property long arg2;
@end
@implementation _1l3utbs_BlockArgs_1wp3it5
@end

typedef void  (^_ListenerTrampoline_95)(void * arg0, id arg1, long arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_95 _1l3utbs_wrapListenerBlock_1wp3it5(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_95 weakSelfBlock = nil;
  _ListenerTrampoline_95 strongSelfBlock = [^void(void * arg0, id arg1, long arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wp3it5* args = [[_1l3utbs_BlockArgs_1wp3it5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_95)(void * waiter, void * arg0, id arg1, long arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_95 _1l3utbs_wrapBlockingBlock_1wp3it5(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_95, ^void(void * arg0, id arg1, long arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wp3it5* args = [[_1l3utbs_BlockArgs_1wp3it5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wp3it5* args = [[_1l3utbs_BlockArgs_1wp3it5 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_111)(void * sel, id arg1, long arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1wp3it5(id target, void * sel, id arg1, long arg2) {
  return ((_ProtocolTrampoline_111)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_e6jln7 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property long arg3;
@end
@implementation _1l3utbs_BlockArgs_e6jln7
@end

typedef void  (^_ListenerTrampoline_96)(void * arg0, id arg1, id arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_96 _1l3utbs_wrapListenerBlock_e6jln7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_96 weakSelfBlock = nil;
  _ListenerTrampoline_96 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_e6jln7* args = [[_1l3utbs_BlockArgs_e6jln7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_96)(void * waiter, void * arg0, id arg1, id arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_96 _1l3utbs_wrapBlockingBlock_e6jln7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_96, ^void(void * arg0, id arg1, id arg2, long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_e6jln7* args = [[_1l3utbs_BlockArgs_e6jln7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_e6jln7* args = [[_1l3utbs_BlockArgs_e6jln7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_112)(void * sel, id arg1, id arg2, long arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_e6jln7(id target, void * sel, id arg1, id arg2, long arg3) {
  return ((_ProtocolTrampoline_112)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_171mqxe : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFSearchResultScope arg2;
@property struct _NSRange arg3;
@property unsigned long arg4;
@end
@implementation _1l3utbs_BlockArgs_171mqxe
@end

typedef void  (^_ListenerTrampoline_97)(void * arg0, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_97 _1l3utbs_wrapListenerBlock_171mqxe(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_97 weakSelfBlock = nil;
  _ListenerTrampoline_97 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_171mqxe* args = [[_1l3utbs_BlockArgs_171mqxe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_97)(void * waiter, void * arg0, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_97 _1l3utbs_wrapBlockingBlock_171mqxe(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_97, ^void(void * arg0, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_171mqxe* args = [[_1l3utbs_BlockArgs_171mqxe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_171mqxe* args = [[_1l3utbs_BlockArgs_171mqxe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_113)(void * sel, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_171mqxe(id target, void * sel, id arg1, PSPDFSearchResultScope arg2, struct _NSRange arg3, unsigned long arg4) {
  return ((_ProtocolTrampoline_113)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1802r7j : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFReachability arg2;
@end
@implementation _1l3utbs_BlockArgs_1802r7j
@end

typedef void  (^_ListenerTrampoline_98)(void * arg0, id arg1, PSPDFReachability arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_98 _1l3utbs_wrapListenerBlock_1802r7j(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_98 weakSelfBlock = nil;
  _ListenerTrampoline_98 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFReachability arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1802r7j* args = [[_1l3utbs_BlockArgs_1802r7j alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_98)(void * waiter, void * arg0, id arg1, PSPDFReachability arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_98 _1l3utbs_wrapBlockingBlock_1802r7j(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_98, ^void(void * arg0, id arg1, PSPDFReachability arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1802r7j* args = [[_1l3utbs_BlockArgs_1802r7j alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1802r7j* args = [[_1l3utbs_BlockArgs_1802r7j alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_114)(void * sel, id arg1, PSPDFReachability arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1802r7j(id target, void * sel, id arg1, PSPDFReachability arg2) {
  return ((_ProtocolTrampoline_114)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_rf5s1g : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFDrawViewInputMode arg2;
@end
@implementation _1l3utbs_BlockArgs_rf5s1g
@end

typedef void  (^_ListenerTrampoline_99)(void * arg0, id arg1, PSPDFDrawViewInputMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_99 _1l3utbs_wrapListenerBlock_rf5s1g(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_99 weakSelfBlock = nil;
  _ListenerTrampoline_99 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFDrawViewInputMode arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rf5s1g* args = [[_1l3utbs_BlockArgs_rf5s1g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_99)(void * waiter, void * arg0, id arg1, PSPDFDrawViewInputMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_99 _1l3utbs_wrapBlockingBlock_rf5s1g(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_99, ^void(void * arg0, id arg1, PSPDFDrawViewInputMode arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rf5s1g* args = [[_1l3utbs_BlockArgs_rf5s1g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_rf5s1g* args = [[_1l3utbs_BlockArgs_rf5s1g alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_115)(void * sel, id arg1, PSPDFDrawViewInputMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_rf5s1g(id target, void * sel, id arg1, PSPDFDrawViewInputMode arg2) {
  return ((_ProtocolTrampoline_115)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_wnetd4 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFDrawViewInputMode arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_wnetd4
@end

typedef void  (^_ListenerTrampoline_100)(void * arg0, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_100 _1l3utbs_wrapListenerBlock_wnetd4(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_100 weakSelfBlock = nil;
  _ListenerTrampoline_100 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wnetd4* args = [[_1l3utbs_BlockArgs_wnetd4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_100)(void * waiter, void * arg0, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_100 _1l3utbs_wrapBlockingBlock_wnetd4(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_100, ^void(void * arg0, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wnetd4* args = [[_1l3utbs_BlockArgs_wnetd4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_wnetd4* args = [[_1l3utbs_BlockArgs_wnetd4 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_116)(void * sel, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_wnetd4(id target, void * sel, id arg1, PSPDFDrawViewInputMode arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_116)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_104z541 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFFlexibleToolbarPosition arg2;
@end
@implementation _1l3utbs_BlockArgs_104z541
@end

typedef void  (^_ListenerTrampoline_101)(void * arg0, id arg1, PSPDFFlexibleToolbarPosition arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_101 _1l3utbs_wrapListenerBlock_104z541(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_101 weakSelfBlock = nil;
  _ListenerTrampoline_101 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFFlexibleToolbarPosition arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_104z541* args = [[_1l3utbs_BlockArgs_104z541 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_101)(void * waiter, void * arg0, id arg1, PSPDFFlexibleToolbarPosition arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_101 _1l3utbs_wrapBlockingBlock_104z541(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_101, ^void(void * arg0, id arg1, PSPDFFlexibleToolbarPosition arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_104z541* args = [[_1l3utbs_BlockArgs_104z541 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_104z541* args = [[_1l3utbs_BlockArgs_104z541 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_117)(void * sel, id arg1, PSPDFFlexibleToolbarPosition arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_104z541(id target, void * sel, id arg1, PSPDFFlexibleToolbarPosition arg2) {
  return ((_ProtocolTrampoline_117)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1wu8oyo : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFKnobType arg1;
@end
@implementation _1l3utbs_BlockArgs_1wu8oyo
@end

typedef void  (^_ListenerTrampoline_102)(void * arg0, PSPDFKnobType arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_102 _1l3utbs_wrapListenerBlock_1wu8oyo(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_102 weakSelfBlock = nil;
  _ListenerTrampoline_102 strongSelfBlock = [^void(void * arg0, PSPDFKnobType arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wu8oyo* args = [[_1l3utbs_BlockArgs_1wu8oyo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_102)(void * waiter, void * arg0, PSPDFKnobType arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_102 _1l3utbs_wrapBlockingBlock_1wu8oyo(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_102, ^void(void * arg0, PSPDFKnobType arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wu8oyo* args = [[_1l3utbs_BlockArgs_1wu8oyo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1wu8oyo* args = [[_1l3utbs_BlockArgs_1wu8oyo alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_118)(void * sel, PSPDFKnobType arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1wu8oyo(id target, void * sel, PSPDFKnobType arg1) {
  return ((_ProtocolTrampoline_118)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_128r5ck : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property CMTime arg2;
@end
@implementation _1l3utbs_BlockArgs_128r5ck
@end

typedef void  (^_ListenerTrampoline_103)(void * arg0, id arg1, CMTime arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_103 _1l3utbs_wrapListenerBlock_128r5ck(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_103 weakSelfBlock = nil;
  _ListenerTrampoline_103 strongSelfBlock = [^void(void * arg0, id arg1, CMTime arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_128r5ck* args = [[_1l3utbs_BlockArgs_128r5ck alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_103)(void * waiter, void * arg0, id arg1, CMTime arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_103 _1l3utbs_wrapBlockingBlock_128r5ck(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_103, ^void(void * arg0, id arg1, CMTime arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_128r5ck* args = [[_1l3utbs_BlockArgs_128r5ck alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_128r5ck* args = [[_1l3utbs_BlockArgs_128r5ck alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_119)(void * sel, id arg1, CMTime arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_128r5ck(id target, void * sel, id arg1, CMTime arg2) {
  return ((_ProtocolTrampoline_119)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_111uk8n : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFMediaPlayerControllerContentState arg2;
@end
@implementation _1l3utbs_BlockArgs_111uk8n
@end

typedef void  (^_ListenerTrampoline_104)(void * arg0, id arg1, PSPDFMediaPlayerControllerContentState arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_104 _1l3utbs_wrapListenerBlock_111uk8n(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_104 weakSelfBlock = nil;
  _ListenerTrampoline_104 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFMediaPlayerControllerContentState arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_111uk8n* args = [[_1l3utbs_BlockArgs_111uk8n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_104)(void * waiter, void * arg0, id arg1, PSPDFMediaPlayerControllerContentState arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_104 _1l3utbs_wrapBlockingBlock_111uk8n(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_104, ^void(void * arg0, id arg1, PSPDFMediaPlayerControllerContentState arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_111uk8n* args = [[_1l3utbs_BlockArgs_111uk8n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_111uk8n* args = [[_1l3utbs_BlockArgs_111uk8n alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_120)(void * sel, id arg1, PSPDFMediaPlayerControllerContentState arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_111uk8n(id target, void * sel, id arg1, PSPDFMediaPlayerControllerContentState arg2) {
  return ((_ProtocolTrampoline_120)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_2xx4dm : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property unsigned long arg3;
@end
@implementation _1l3utbs_BlockArgs_2xx4dm
@end

typedef void  (^_ListenerTrampoline_105)(void * arg0, id arg1, id arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_105 _1l3utbs_wrapListenerBlock_2xx4dm(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_105 weakSelfBlock = nil;
  _ListenerTrampoline_105 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, unsigned long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_2xx4dm* args = [[_1l3utbs_BlockArgs_2xx4dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_105)(void * waiter, void * arg0, id arg1, id arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_105 _1l3utbs_wrapBlockingBlock_2xx4dm(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_105, ^void(void * arg0, id arg1, id arg2, unsigned long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_2xx4dm* args = [[_1l3utbs_BlockArgs_2xx4dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_2xx4dm* args = [[_1l3utbs_BlockArgs_2xx4dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_121)(void * sel, id arg1, id arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_2xx4dm(id target, void * sel, id arg1, id arg2, unsigned long arg3) {
  return ((_ProtocolTrampoline_121)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_lieacw : NSObject
@property (copy) id block;
@property void * arg0;
@property unsigned long arg1;
@property (strong) id arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_lieacw
@end

typedef void  (^_ListenerTrampoline_106)(void * arg0, unsigned long arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_106 _1l3utbs_wrapListenerBlock_lieacw(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_106 weakSelfBlock = nil;
  _ListenerTrampoline_106 strongSelfBlock = [^void(void * arg0, unsigned long arg1, id arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lieacw* args = [[_1l3utbs_BlockArgs_lieacw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_106)(void * waiter, void * arg0, unsigned long arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_106 _1l3utbs_wrapBlockingBlock_lieacw(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_106, ^void(void * arg0, unsigned long arg1, id arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lieacw* args = [[_1l3utbs_BlockArgs_lieacw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_lieacw* args = [[_1l3utbs_BlockArgs_lieacw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_122)(void * sel, unsigned long arg1, id arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_lieacw(id target, void * sel, unsigned long arg1, id arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_122)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_c2yeeh : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property unsigned long arg2;
@property unsigned long arg3;
@end
@implementation _1l3utbs_BlockArgs_c2yeeh
@end

typedef void  (^_ListenerTrampoline_107)(void * arg0, id arg1, unsigned long arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_107 _1l3utbs_wrapListenerBlock_c2yeeh(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_107 weakSelfBlock = nil;
  _ListenerTrampoline_107 strongSelfBlock = [^void(void * arg0, id arg1, unsigned long arg2, unsigned long arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c2yeeh* args = [[_1l3utbs_BlockArgs_c2yeeh alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_107)(void * waiter, void * arg0, id arg1, unsigned long arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_107 _1l3utbs_wrapBlockingBlock_c2yeeh(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_107, ^void(void * arg0, id arg1, unsigned long arg2, unsigned long arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c2yeeh* args = [[_1l3utbs_BlockArgs_c2yeeh alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_c2yeeh* args = [[_1l3utbs_BlockArgs_c2yeeh alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_123)(void * sel, id arg1, unsigned long arg2, unsigned long arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_c2yeeh(id target, void * sel, id arg1, unsigned long arg2, unsigned long arg3) {
  return ((_ProtocolTrampoline_123)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_16yqbmn : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFResizableViewOuterKnob arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_16yqbmn
@end

typedef void  (^_ListenerTrampoline_108)(void * arg0, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_108 _1l3utbs_wrapListenerBlock_16yqbmn(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_108 weakSelfBlock = nil;
  _ListenerTrampoline_108 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_16yqbmn* args = [[_1l3utbs_BlockArgs_16yqbmn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_108)(void * waiter, void * arg0, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_108 _1l3utbs_wrapBlockingBlock_16yqbmn(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_108, ^void(void * arg0, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_16yqbmn* args = [[_1l3utbs_BlockArgs_16yqbmn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_16yqbmn* args = [[_1l3utbs_BlockArgs_16yqbmn alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_124)(void * sel, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_16yqbmn(id target, void * sel, id arg1, PSPDFResizableViewOuterKnob arg2, BOOL arg3) {
  return ((_ProtocolTrampoline_124)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_m9e95d : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFSearchStatus arg1;
@property unsigned long arg2;
@property unsigned long arg3;
@property unsigned long arg4;
@end
@implementation _1l3utbs_BlockArgs_m9e95d
@end

typedef void  (^_ListenerTrampoline_109)(void * arg0, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_109 _1l3utbs_wrapListenerBlock_m9e95d(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_109 weakSelfBlock = nil;
  _ListenerTrampoline_109 strongSelfBlock = [^void(void * arg0, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m9e95d* args = [[_1l3utbs_BlockArgs_m9e95d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_109)(void * waiter, void * arg0, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_109 _1l3utbs_wrapBlockingBlock_m9e95d(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_109, ^void(void * arg0, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m9e95d* args = [[_1l3utbs_BlockArgs_m9e95d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_m9e95d* args = [[_1l3utbs_BlockArgs_m9e95d alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_125)(void * sel, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_m9e95d(id target, void * sel, PSPDFSearchStatus arg1, unsigned long arg2, unsigned long arg3, unsigned long arg4) {
  return ((_ProtocolTrampoline_125)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_ustzvs : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property struct CGRect arg2;
@end
@implementation _1l3utbs_BlockArgs_ustzvs
@end

typedef void  (^_ListenerTrampoline_110)(void * arg0, id arg1, struct CGRect arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_110 _1l3utbs_wrapListenerBlock_ustzvs(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_110 weakSelfBlock = nil;
  _ListenerTrampoline_110 strongSelfBlock = [^void(void * arg0, id arg1, struct CGRect arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ustzvs* args = [[_1l3utbs_BlockArgs_ustzvs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_110)(void * waiter, void * arg0, id arg1, struct CGRect arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_110 _1l3utbs_wrapBlockingBlock_ustzvs(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_110, ^void(void * arg0, id arg1, struct CGRect arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ustzvs* args = [[_1l3utbs_BlockArgs_ustzvs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ustzvs* args = [[_1l3utbs_BlockArgs_ustzvs alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_126)(void * sel, id arg1, struct CGRect arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_ustzvs(id target, void * sel, id arg1, struct CGRect arg2) {
  return ((_ProtocolTrampoline_126)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1xbwpdm : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property PSPDFSignatureHashAlgorithm arg3;
@property (copy) id arg4;
@end
@implementation _1l3utbs_BlockArgs_1xbwpdm
@end

typedef void  (^_ListenerTrampoline_111)(void * arg0, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_111 _1l3utbs_wrapListenerBlock_1xbwpdm(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_111 weakSelfBlock = nil;
  _ListenerTrampoline_111 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1xbwpdm* args = [[_1l3utbs_BlockArgs_1xbwpdm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_111)(void * waiter, void * arg0, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_111 _1l3utbs_wrapBlockingBlock_1xbwpdm(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_111, ^void(void * arg0, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1xbwpdm* args = [[_1l3utbs_BlockArgs_1xbwpdm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1xbwpdm* args = [[_1l3utbs_BlockArgs_1xbwpdm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_127)(void * sel, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1xbwpdm(id target, void * sel, id arg1, id arg2, PSPDFSignatureHashAlgorithm arg3, id arg4) {
  return ((_ProtocolTrampoline_127)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_j32p5m : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFStatefulViewState arg1;
@end
@implementation _1l3utbs_BlockArgs_j32p5m
@end

typedef void  (^_ListenerTrampoline_112)(void * arg0, PSPDFStatefulViewState arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_112 _1l3utbs_wrapListenerBlock_j32p5m(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_112 weakSelfBlock = nil;
  _ListenerTrampoline_112 strongSelfBlock = [^void(void * arg0, PSPDFStatefulViewState arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_j32p5m* args = [[_1l3utbs_BlockArgs_j32p5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_112)(void * waiter, void * arg0, PSPDFStatefulViewState arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_112 _1l3utbs_wrapBlockingBlock_j32p5m(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_112, ^void(void * arg0, PSPDFStatefulViewState arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_j32p5m* args = [[_1l3utbs_BlockArgs_j32p5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_j32p5m* args = [[_1l3utbs_BlockArgs_j32p5m alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_128)(void * sel, PSPDFStatefulViewState arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_j32p5m(id target, void * sel, PSPDFStatefulViewState arg1) {
  return ((_ProtocolTrampoline_128)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_pzjmfe : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFStatefulViewState arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_pzjmfe
@end

typedef void  (^_ListenerTrampoline_113)(void * arg0, PSPDFStatefulViewState arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_113 _1l3utbs_wrapListenerBlock_pzjmfe(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_113 weakSelfBlock = nil;
  _ListenerTrampoline_113 strongSelfBlock = [^void(void * arg0, PSPDFStatefulViewState arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pzjmfe* args = [[_1l3utbs_BlockArgs_pzjmfe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_113)(void * waiter, void * arg0, PSPDFStatefulViewState arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_113 _1l3utbs_wrapBlockingBlock_pzjmfe(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_113, ^void(void * arg0, PSPDFStatefulViewState arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pzjmfe* args = [[_1l3utbs_BlockArgs_pzjmfe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_pzjmfe* args = [[_1l3utbs_BlockArgs_pzjmfe alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_129)(void * sel, PSPDFStatefulViewState arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_pzjmfe(id target, void * sel, PSPDFStatefulViewState arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_129)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1oxtwsg : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property unsigned long arg4;
@end
@implementation _1l3utbs_BlockArgs_1oxtwsg
@end

typedef void  (^_ListenerTrampoline_114)(void * arg0, id arg1, id arg2, id arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_114 _1l3utbs_wrapListenerBlock_1oxtwsg(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_114 weakSelfBlock = nil;
  _ListenerTrampoline_114 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, unsigned long arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1oxtwsg* args = [[_1l3utbs_BlockArgs_1oxtwsg alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_114)(void * waiter, void * arg0, id arg1, id arg2, id arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_114 _1l3utbs_wrapBlockingBlock_1oxtwsg(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_114, ^void(void * arg0, id arg1, id arg2, id arg3, unsigned long arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1oxtwsg* args = [[_1l3utbs_BlockArgs_1oxtwsg alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1oxtwsg* args = [[_1l3utbs_BlockArgs_1oxtwsg alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_130)(void * sel, id arg1, id arg2, id arg3, unsigned long arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1oxtwsg(id target, void * sel, id arg1, id arg2, id arg3, unsigned long arg4) {
  return ((_ProtocolTrampoline_130)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_vgp0rj : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property BOOL arg4;
@property BOOL arg5;
@end
@implementation _1l3utbs_BlockArgs_vgp0rj
@end

typedef void  (^_ListenerTrampoline_115)(void * arg0, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_115 _1l3utbs_wrapListenerBlock_vgp0rj(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_115 weakSelfBlock = nil;
  _ListenerTrampoline_115 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vgp0rj* args = [[_1l3utbs_BlockArgs_vgp0rj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_115)(void * waiter, void * arg0, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_115 _1l3utbs_wrapBlockingBlock_vgp0rj(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_115, ^void(void * arg0, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vgp0rj* args = [[_1l3utbs_BlockArgs_vgp0rj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vgp0rj* args = [[_1l3utbs_BlockArgs_vgp0rj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_131)(void * sel, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_vgp0rj(id target, void * sel, id arg1, id arg2, id arg3, BOOL arg4, BOOL arg5) {
  return ((_ProtocolTrampoline_131)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_5qyi04 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property struct CGRect arg4;
@end
@implementation _1l3utbs_BlockArgs_5qyi04
@end

typedef void  (^_ListenerTrampoline_116)(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_116 _1l3utbs_wrapListenerBlock_5qyi04(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_116 weakSelfBlock = nil;
  _ListenerTrampoline_116 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5qyi04* args = [[_1l3utbs_BlockArgs_5qyi04 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_116)(void * waiter, void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_116 _1l3utbs_wrapBlockingBlock_5qyi04(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_116, ^void(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5qyi04* args = [[_1l3utbs_BlockArgs_5qyi04 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5qyi04* args = [[_1l3utbs_BlockArgs_5qyi04 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_132)(void * sel, id arg1, id arg2, id arg3, struct CGRect arg4);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_5qyi04(id target, void * sel, id arg1, id arg2, id arg3, struct CGRect arg4) {
  return ((_ProtocolTrampoline_132)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_vdw7q2 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property unsigned long arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_vdw7q2
@end

typedef void  (^_ListenerTrampoline_117)(void * arg0, id arg1, unsigned long arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_117 _1l3utbs_wrapListenerBlock_vdw7q2(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_117 weakSelfBlock = nil;
  _ListenerTrampoline_117 strongSelfBlock = [^void(void * arg0, id arg1, unsigned long arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vdw7q2* args = [[_1l3utbs_BlockArgs_vdw7q2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_117)(void * waiter, void * arg0, id arg1, unsigned long arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_117 _1l3utbs_wrapBlockingBlock_vdw7q2(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_117, ^void(void * arg0, id arg1, unsigned long arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vdw7q2* args = [[_1l3utbs_BlockArgs_vdw7q2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vdw7q2* args = [[_1l3utbs_BlockArgs_vdw7q2 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_133)(void * sel, id arg1, unsigned long arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_vdw7q2(id target, void * sel, id arg1, unsigned long arg2, id arg3) {
  return ((_ProtocolTrampoline_133)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1qa0tp6 : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property (strong) id arg3;
@property struct CGRect arg4;
@property (strong) id arg5;
@end
@implementation _1l3utbs_BlockArgs_1qa0tp6
@end

typedef void  (^_ListenerTrampoline_118)(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_118 _1l3utbs_wrapListenerBlock_1qa0tp6(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_118 weakSelfBlock = nil;
  _ListenerTrampoline_118 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qa0tp6* args = [[_1l3utbs_BlockArgs_1qa0tp6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_118)(void * waiter, void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_118 _1l3utbs_wrapBlockingBlock_1qa0tp6(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_118, ^void(void * arg0, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qa0tp6* args = [[_1l3utbs_BlockArgs_1qa0tp6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qa0tp6* args = [[_1l3utbs_BlockArgs_1qa0tp6 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      args.arg4 = arg4;
      args.arg5 = arg5;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_134)(void * sel, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1qa0tp6(id target, void * sel, id arg1, id arg2, id arg3, struct CGRect arg4, id arg5) {
  return ((_ProtocolTrampoline_134)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3, arg4, arg5);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_v1sln : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFControllerState arg2;
@property (strong) id arg3;
@end
@implementation _1l3utbs_BlockArgs_v1sln
@end

typedef void  (^_ListenerTrampoline_119)(void * arg0, id arg1, PSPDFControllerState arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_119 _1l3utbs_wrapListenerBlock_v1sln(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_119 weakSelfBlock = nil;
  _ListenerTrampoline_119 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFControllerState arg2, id arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_v1sln* args = [[_1l3utbs_BlockArgs_v1sln alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_119)(void * waiter, void * arg0, id arg1, PSPDFControllerState arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_119 _1l3utbs_wrapBlockingBlock_v1sln(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_119, ^void(void * arg0, id arg1, PSPDFControllerState arg2, id arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_v1sln* args = [[_1l3utbs_BlockArgs_v1sln alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_v1sln* args = [[_1l3utbs_BlockArgs_v1sln alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_135)(void * sel, id arg1, PSPDFControllerState arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_v1sln(id target, void * sel, id arg1, PSPDFControllerState arg2, id arg3) {
  return ((_ProtocolTrampoline_135)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_gctmpw : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property PSPDFViewMode arg2;
@end
@implementation _1l3utbs_BlockArgs_gctmpw
@end

typedef void  (^_ListenerTrampoline_120)(void * arg0, id arg1, PSPDFViewMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_120 _1l3utbs_wrapListenerBlock_gctmpw(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_120 weakSelfBlock = nil;
  _ListenerTrampoline_120 strongSelfBlock = [^void(void * arg0, id arg1, PSPDFViewMode arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gctmpw* args = [[_1l3utbs_BlockArgs_gctmpw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_120)(void * waiter, void * arg0, id arg1, PSPDFViewMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_120 _1l3utbs_wrapBlockingBlock_gctmpw(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_120, ^void(void * arg0, id arg1, PSPDFViewMode arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gctmpw* args = [[_1l3utbs_BlockArgs_gctmpw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gctmpw* args = [[_1l3utbs_BlockArgs_gctmpw alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_136)(void * sel, id arg1, PSPDFViewMode arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_gctmpw(id target, void * sel, id arg1, PSPDFViewMode arg2) {
  return ((_ProtocolTrampoline_136)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_ty5tme : NSObject
@property (copy) id block;
@property void * arg0;
@property PSPDFViewMode arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_ty5tme
@end

typedef void  (^_ListenerTrampoline_121)(void * arg0, PSPDFViewMode arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_121 _1l3utbs_wrapListenerBlock_ty5tme(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_121 weakSelfBlock = nil;
  _ListenerTrampoline_121 strongSelfBlock = [^void(void * arg0, PSPDFViewMode arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ty5tme* args = [[_1l3utbs_BlockArgs_ty5tme alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_121)(void * waiter, void * arg0, PSPDFViewMode arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_121 _1l3utbs_wrapBlockingBlock_ty5tme(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_121, ^void(void * arg0, PSPDFViewMode arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ty5tme* args = [[_1l3utbs_BlockArgs_ty5tme alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_ty5tme* args = [[_1l3utbs_BlockArgs_ty5tme alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_137)(void * sel, PSPDFViewMode arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_ty5tme(id target, void * sel, PSPDFViewMode arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_137)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_kr3lox : NSObject
@property (copy) id block;
@property void * arg0;
@property UIBarStyle arg1;
@end
@implementation _1l3utbs_BlockArgs_kr3lox
@end

typedef void  (^_ListenerTrampoline_122)(void * arg0, UIBarStyle arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_122 _1l3utbs_wrapListenerBlock_kr3lox(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_122 weakSelfBlock = nil;
  _ListenerTrampoline_122 strongSelfBlock = [^void(void * arg0, UIBarStyle arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_kr3lox* args = [[_1l3utbs_BlockArgs_kr3lox alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_122)(void * waiter, void * arg0, UIBarStyle arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_122 _1l3utbs_wrapBlockingBlock_kr3lox(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_122, ^void(void * arg0, UIBarStyle arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_kr3lox* args = [[_1l3utbs_BlockArgs_kr3lox alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_kr3lox* args = [[_1l3utbs_BlockArgs_kr3lox alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_138)(void * sel, UIBarStyle arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_kr3lox(id target, void * sel, UIBarStyle arg1) {
  return ((_ProtocolTrampoline_138)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1y0a88x : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property struct CGPoint arg2;
@property struct CGPoint * arg3;
@end
@implementation _1l3utbs_BlockArgs_1y0a88x
@end

typedef void  (^_ListenerTrampoline_123)(void * arg0, id arg1, struct CGPoint arg2, struct CGPoint * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_123 _1l3utbs_wrapListenerBlock_1y0a88x(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_123 weakSelfBlock = nil;
  _ListenerTrampoline_123 strongSelfBlock = [^void(void * arg0, id arg1, struct CGPoint arg2, struct CGPoint * arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1y0a88x* args = [[_1l3utbs_BlockArgs_1y0a88x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_123)(void * waiter, void * arg0, id arg1, struct CGPoint arg2, struct CGPoint * arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_123 _1l3utbs_wrapBlockingBlock_1y0a88x(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_123, ^void(void * arg0, id arg1, struct CGPoint arg2, struct CGPoint * arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1y0a88x* args = [[_1l3utbs_BlockArgs_1y0a88x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1y0a88x* args = [[_1l3utbs_BlockArgs_1y0a88x alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_139)(void * sel, id arg1, struct CGPoint arg2, struct CGPoint * arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1y0a88x(id target, void * sel, id arg1, struct CGPoint arg2, struct CGPoint * arg3) {
  return ((_ProtocolTrampoline_139)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_gxqm8e : NSObject
@property (copy) id block;
@property void * arg0;
@property (strong) id arg1;
@property (strong) id arg2;
@property double arg3;
@end
@implementation _1l3utbs_BlockArgs_gxqm8e
@end

typedef void  (^_ListenerTrampoline_124)(void * arg0, id arg1, id arg2, double arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_124 _1l3utbs_wrapListenerBlock_gxqm8e(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_124 weakSelfBlock = nil;
  _ListenerTrampoline_124 strongSelfBlock = [^void(void * arg0, id arg1, id arg2, double arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gxqm8e* args = [[_1l3utbs_BlockArgs_gxqm8e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_124)(void * waiter, void * arg0, id arg1, id arg2, double arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_124 _1l3utbs_wrapBlockingBlock_gxqm8e(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_124, ^void(void * arg0, id arg1, id arg2, double arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gxqm8e* args = [[_1l3utbs_BlockArgs_gxqm8e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_gxqm8e* args = [[_1l3utbs_BlockArgs_gxqm8e alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_140)(void * sel, id arg1, id arg2, double arg3);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_gxqm8e(id target, void * sel, id arg1, id arg2, double arg3) {
  return ((_ProtocolTrampoline_140)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_10lndml : NSObject
@property (copy) id block;
@property void * arg0;
@property BOOL arg1;
@end
@implementation _1l3utbs_BlockArgs_10lndml
@end

typedef void  (^_ListenerTrampoline_125)(void * arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_125 _1l3utbs_wrapListenerBlock_10lndml(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_125 weakSelfBlock = nil;
  _ListenerTrampoline_125 strongSelfBlock = [^void(void * arg0, BOOL arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_10lndml* args = [[_1l3utbs_BlockArgs_10lndml alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_125)(void * waiter, void * arg0, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_125 _1l3utbs_wrapBlockingBlock_10lndml(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_125, ^void(void * arg0, BOOL arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_10lndml* args = [[_1l3utbs_BlockArgs_10lndml alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_10lndml* args = [[_1l3utbs_BlockArgs_10lndml alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_141)(void * sel, BOOL arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_10lndml(id target, void * sel, BOOL arg1) {
  return ((_ProtocolTrampoline_141)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_5si851 : NSObject
@property (copy) id block;
@property void * arg0;
@property BOOL arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_5si851
@end

typedef void  (^_ListenerTrampoline_126)(void * arg0, BOOL arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_126 _1l3utbs_wrapListenerBlock_5si851(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_126 weakSelfBlock = nil;
  _ListenerTrampoline_126 strongSelfBlock = [^void(void * arg0, BOOL arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5si851* args = [[_1l3utbs_BlockArgs_5si851 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_126)(void * waiter, void * arg0, BOOL arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_126 _1l3utbs_wrapBlockingBlock_5si851(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_126, ^void(void * arg0, BOOL arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5si851* args = [[_1l3utbs_BlockArgs_5si851 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_5si851* args = [[_1l3utbs_BlockArgs_5si851 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_142)(void * sel, BOOL arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_5si851(id target, void * sel, BOOL arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_142)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_qoqyjy : NSObject
@property (copy) id block;
@property void * arg0;
@property unsigned long arg1;
@property BOOL arg2;
@end
@implementation _1l3utbs_BlockArgs_qoqyjy
@end

typedef void  (^_ListenerTrampoline_127)(void * arg0, unsigned long arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_127 _1l3utbs_wrapListenerBlock_qoqyjy(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_127 weakSelfBlock = nil;
  _ListenerTrampoline_127 strongSelfBlock = [^void(void * arg0, unsigned long arg1, BOOL arg2) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qoqyjy* args = [[_1l3utbs_BlockArgs_qoqyjy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_127)(void * waiter, void * arg0, unsigned long arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_127 _1l3utbs_wrapBlockingBlock_qoqyjy(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_127, ^void(void * arg0, unsigned long arg1, BOOL arg2), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qoqyjy* args = [[_1l3utbs_BlockArgs_qoqyjy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_qoqyjy* args = [[_1l3utbs_BlockArgs_qoqyjy alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_143)(void * sel, unsigned long arg1, BOOL arg2);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_qoqyjy(id target, void * sel, unsigned long arg1, BOOL arg2) {
  return ((_ProtocolTrampoline_143)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1l4hxwm : NSObject
@property (copy) id block;
@property void * arg0;
@property (copy) id arg1;
@end
@implementation _1l3utbs_BlockArgs_1l4hxwm
@end

typedef void  (^_ListenerTrampoline_128)(void * arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_128 _1l3utbs_wrapListenerBlock_1l4hxwm(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_128 weakSelfBlock = nil;
  _ListenerTrampoline_128 strongSelfBlock = [^void(void * arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1l4hxwm* args = [[_1l3utbs_BlockArgs_1l4hxwm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_128)(void * waiter, void * arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_128 _1l3utbs_wrapBlockingBlock_1l4hxwm(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_128, ^void(void * arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1l4hxwm* args = [[_1l3utbs_BlockArgs_1l4hxwm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1l4hxwm* args = [[_1l3utbs_BlockArgs_1l4hxwm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef void  (^_ProtocolTrampoline_144)(void * sel, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
void  _1l3utbs_protocolTrampoline_1l4hxwm(id target, void * sel, id arg1) {
  return ((_ProtocolTrampoline_144)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1);
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1g2tbdc : NSObject
@property (copy) id block;
@property nw_browser_state_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_1g2tbdc
@end

typedef void  (^_ListenerTrampoline_129)(nw_browser_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_129 _1l3utbs_wrapListenerBlock_1g2tbdc(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_129 weakSelfBlock = nil;
  _ListenerTrampoline_129 strongSelfBlock = [^void(nw_browser_state_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1g2tbdc* args = [[_1l3utbs_BlockArgs_1g2tbdc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_129)(void * waiter, nw_browser_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_129 _1l3utbs_wrapBlockingBlock_1g2tbdc(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_129, ^void(nw_browser_state_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1g2tbdc* args = [[_1l3utbs_BlockArgs_1g2tbdc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1g2tbdc* args = [[_1l3utbs_BlockArgs_1g2tbdc alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_z58qem : NSObject
@property (copy) id block;
@property nw_connection_group_state_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_z58qem
@end

typedef void  (^_ListenerTrampoline_130)(nw_connection_group_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_130 _1l3utbs_wrapListenerBlock_z58qem(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_130 weakSelfBlock = nil;
  _ListenerTrampoline_130 strongSelfBlock = [^void(nw_connection_group_state_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_z58qem* args = [[_1l3utbs_BlockArgs_z58qem alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_130)(void * waiter, nw_connection_group_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_130 _1l3utbs_wrapBlockingBlock_z58qem(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_130, ^void(nw_connection_group_state_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_z58qem* args = [[_1l3utbs_BlockArgs_z58qem alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_z58qem* args = [[_1l3utbs_BlockArgs_z58qem alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1a8f0dm : NSObject
@property (copy) id block;
@property nw_connection_state_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_1a8f0dm
@end

typedef void  (^_ListenerTrampoline_131)(nw_connection_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_131 _1l3utbs_wrapListenerBlock_1a8f0dm(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_131 weakSelfBlock = nil;
  _ListenerTrampoline_131 strongSelfBlock = [^void(nw_connection_state_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a8f0dm* args = [[_1l3utbs_BlockArgs_1a8f0dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_131)(void * waiter, nw_connection_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_131 _1l3utbs_wrapBlockingBlock_1a8f0dm(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_131, ^void(nw_connection_state_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a8f0dm* args = [[_1l3utbs_BlockArgs_1a8f0dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1a8f0dm* args = [[_1l3utbs_BlockArgs_1a8f0dm alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1qkc9y7 : NSObject
@property (copy) id block;
@property nw_ethernet_channel_state_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_1qkc9y7
@end

typedef void  (^_ListenerTrampoline_132)(nw_ethernet_channel_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_132 _1l3utbs_wrapListenerBlock_1qkc9y7(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_132 weakSelfBlock = nil;
  _ListenerTrampoline_132 strongSelfBlock = [^void(nw_ethernet_channel_state_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qkc9y7* args = [[_1l3utbs_BlockArgs_1qkc9y7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_132)(void * waiter, nw_ethernet_channel_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_132 _1l3utbs_wrapBlockingBlock_1qkc9y7(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_132, ^void(nw_ethernet_channel_state_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qkc9y7* args = [[_1l3utbs_BlockArgs_1qkc9y7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qkc9y7* args = [[_1l3utbs_BlockArgs_1qkc9y7 alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_vrbbwj : NSObject
@property (copy) id block;
@property (strong) id arg0;
@property (strong) id arg1;
@property size_t arg2;
@property BOOL arg3;
@end
@implementation _1l3utbs_BlockArgs_vrbbwj
@end

typedef void  (^_ListenerTrampoline_133)(id arg0, id arg1, size_t arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_133 _1l3utbs_wrapListenerBlock_vrbbwj(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_133 weakSelfBlock = nil;
  _ListenerTrampoline_133 strongSelfBlock = [^void(id arg0, id arg1, size_t arg2, BOOL arg3) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vrbbwj* args = [[_1l3utbs_BlockArgs_vrbbwj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_133)(void * waiter, id arg0, id arg1, size_t arg2, BOOL arg3);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_133 _1l3utbs_wrapBlockingBlock_vrbbwj(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_133, ^void(id arg0, id arg1, size_t arg2, BOOL arg3), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vrbbwj* args = [[_1l3utbs_BlockArgs_vrbbwj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_vrbbwj* args = [[_1l3utbs_BlockArgs_vrbbwj alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      args.arg2 = arg2;
      args.arg3 = arg3;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

__attribute__((visibility("default")))
@interface _1l3utbs_BlockArgs_1qfkyaa : NSObject
@property (copy) id block;
@property nw_listener_state_t arg0;
@property (strong) id arg1;
@end
@implementation _1l3utbs_BlockArgs_1qfkyaa
@end

typedef void  (^_ListenerTrampoline_134)(nw_listener_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_134 _1l3utbs_wrapListenerBlock_1qfkyaa(
    int64_t port, DOBJC_Context* ctx) NS_RETURNS_RETAINED {
  __block __weak _ListenerTrampoline_134 weakSelfBlock = nil;
  _ListenerTrampoline_134 strongSelfBlock = [^void(nw_listener_state_t arg0, id arg1) {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qfkyaa* args = [[_1l3utbs_BlockArgs_1qfkyaa alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeListenerPortBlock(port, (__bridge_retained void*)args);
    }
  } copy];
  weakSelfBlock = strongSelfBlock;
  return strongSelfBlock;
}

typedef void  (^_BlockingTrampoline_134)(void * waiter, nw_listener_state_t arg0, id arg1);
__attribute__((visibility("default"))) __attribute__((used))
_ListenerTrampoline_134 _1l3utbs_wrapBlockingBlock_1qfkyaa(int64_t port, DOBJC_Context* ctx,
    void (*directInvoke)(void*)) NS_RETURNS_RETAINED {
  BLOCKING_BLOCK_IMPL(ctx, _ListenerTrampoline_134, ^void(nw_listener_state_t arg0, id arg1), {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qfkyaa* args = [[_1l3utbs_BlockArgs_1qfkyaa alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      directInvoke((__bridge_retained void*)args);
    }
  }, {
    @autoreleasepool {
      _1l3utbs_BlockArgs_1qfkyaa* args = [[_1l3utbs_BlockArgs_1qfkyaa alloc] init];
      args.block = weakSelfBlock;
      args.arg0 = arg0;
      args.arg1 = arg1;
      ctx->invokeBlockingPortBlock(port, (__bridge_retained void*)args, waiter);
    }
  });
}

typedef id  (^_ProtocolTrampoline_145)(void * sel, PSPDFDataSinkOptions arg1, id * arg2);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1hoaye0(id target, void * sel, PSPDFDataSinkOptions arg1, id * arg2) {
  return ((_ProtocolTrampoline_145)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2);
}

typedef id  (^_ProtocolTrampoline_146)(void * sel, unsigned long arg1, struct CGSize arg2, id arg3);
__attribute__((visibility("default"))) __attribute__((used))
id  _1l3utbs_protocolTrampoline_1x2t90h(id target, void * sel, unsigned long arg1, struct CGSize arg2, id arg3) {
  return ((_ProtocolTrampoline_146)((id (*)(id, SEL, SEL))objc_msgSend)(target, @selector(getDOBJCDartProtocolMethodForSelector:), sel))(sel, arg1, arg2, arg3);
}

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnalyticsClient(void) { return @protocol(PSPDFAnalyticsClient); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationGridViewControllerDataSource(void) { return @protocol(PSPDFAnnotationGridViewControllerDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationGridViewControllerDelegate(void) { return @protocol(PSPDFAnnotationGridViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationPresenting(void) { return @protocol(PSPDFAnnotationPresenting); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationProvider(void) { return @protocol(PSPDFAnnotationProvider); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationProviderChangeNotifier(void) { return @protocol(PSPDFAnnotationProviderChangeNotifier); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationProviderDelegate(void) { return @protocol(PSPDFAnnotationProviderDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationSetStore(void) { return @protocol(PSPDFAnnotationSetStore); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationStateManagerDelegate(void) { return @protocol(PSPDFAnnotationStateManagerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationStyleManager(void) { return @protocol(PSPDFAnnotationStyleManager); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationStyleViewControllerDelegate(void) { return @protocol(PSPDFAnnotationStyleViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationTableViewControllerDelegate(void) { return @protocol(PSPDFAnnotationTableViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAnnotationUpdate(void) { return @protocol(PSPDFAnnotationUpdate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAppearanceModeManagerDelegate(void) { return @protocol(PSPDFAppearanceModeManagerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAppearanceStreamGenerating(void) { return @protocol(PSPDFAppearanceStreamGenerating); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFApplication(void) { return @protocol(PSPDFApplication); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFApplicationPolicy(void) { return @protocol(PSPDFApplicationPolicy); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFAvoidingScrollViewDelegate(void) { return @protocol(PSPDFAvoidingScrollViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFBackForwardActionListDelegate(void) { return @protocol(PSPDFBackForwardActionListDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFBookmarkProvider(void) { return @protocol(PSPDFBookmarkProvider); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFBookmarkTableViewCellDelegate(void) { return @protocol(PSPDFBookmarkTableViewCellDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFBookmarkViewControllerDelegate(void) { return @protocol(PSPDFBookmarkViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFCertificatePickerViewControllerDelegate(void) { return @protocol(PSPDFCertificatePickerViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFCollectionViewDelegateThumbnailFlowLayout(void) { return @protocol(PSPDFCollectionViewDelegateThumbnailFlowLayout); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFConflictResolutionManagerDelegate(void) { return @protocol(PSPDFConflictResolutionManagerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFContainerViewControllerDelegate(void) { return @protocol(PSPDFContainerViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFControlDelegate(void) { return @protocol(PSPDFControlDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFControllerStateHandling(void) { return @protocol(PSPDFControllerStateHandling); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFCoordinatedFileDataProviding(void) { return @protocol(PSPDFCoordinatedFileDataProviding); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDataProviding(void) { return @protocol(PSPDFDataProviding); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDataSink(void) { return @protocol(PSPDFDataSink); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDatabaseEncryptionProvider(void) { return @protocol(PSPDFDatabaseEncryptionProvider); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDetachedUndoRecorder(void) { return @protocol(PSPDFDetachedUndoRecorder); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentAlignmentViewControllerDelegate(void) { return @protocol(PSPDFDocumentAlignmentViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentDelegate(void) { return @protocol(PSPDFDocumentDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentEditorConfigurationConfigurable(void) { return @protocol(PSPDFDocumentEditorConfigurationConfigurable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentEditorDelegate(void) { return @protocol(PSPDFDocumentEditorDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentEditorToolbarControllerDelegate(void) { return @protocol(PSPDFDocumentEditorToolbarControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentFeaturesObserver(void) { return @protocol(PSPDFDocumentFeaturesObserver); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentFeaturesSource(void) { return @protocol(PSPDFDocumentFeaturesSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentInfoController(void) { return @protocol(PSPDFDocumentInfoController); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentInfoCoordinatorDelegate(void) { return @protocol(PSPDFDocumentInfoCoordinatorDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentInfoViewControllerDelegate(void) { return @protocol(PSPDFDocumentInfoViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentPickerControllerDelegate(void) { return @protocol(PSPDFDocumentPickerControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentProviderDelegate(void) { return @protocol(PSPDFDocumentProviderDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentSharingViewControllerDelegate(void) { return @protocol(PSPDFDocumentSharingViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentSignerDataSource(void) { return @protocol(PSPDFDocumentSignerDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentSignerDelegate(void) { return @protocol(PSPDFDocumentSignerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentViewControllerDelegate(void) { return @protocol(PSPDFDocumentViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDocumentViewInteractions(void) { return @protocol(PSPDFDocumentViewInteractions); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDownloadManagerDelegate(void) { return @protocol(PSPDFDownloadManagerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDownloadManagerPolicy(void) { return @protocol(PSPDFDownloadManagerPolicy); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFDrawViewDelegate(void) { return @protocol(PSPDFDrawViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFEmbeddedFilesViewControllerDelegate(void) { return @protocol(PSPDFEmbeddedFilesViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFEraseOverlayDataSource(void) { return @protocol(PSPDFEraseOverlayDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFErrorHandler(void) { return @protocol(PSPDFErrorHandler); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFExternalSignature(void) { return @protocol(PSPDFExternalSignature); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFExternalURLHandler(void) { return @protocol(PSPDFExternalURLHandler); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFileCoordinationDelegate(void) { return @protocol(PSPDFFileCoordinationDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFileDataProviding(void) { return @protocol(PSPDFFileDataProviding); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFileManager(void) { return @protocol(PSPDFFileManager); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFlexibleToolbarContainerDelegate(void) { return @protocol(PSPDFFlexibleToolbarContainerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFlexibleToolbarDelegate(void) { return @protocol(PSPDFFlexibleToolbarDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFontPickerViewControllerDelegate(void) { return @protocol(PSPDFFontPickerViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFormFieldIdentifier(void) { return @protocol(PSPDFFormFieldIdentifier); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFormInputAccessoryViewDelegate(void) { return @protocol(PSPDFFormInputAccessoryViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFormSubmissionDelegate(void) { return @protocol(PSPDFFormSubmissionDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFFreeTextAccessoryViewDelegate(void) { return @protocol(PSPDFFreeTextAccessoryViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFGalleryContentViewCaption(void) { return @protocol(PSPDFGalleryContentViewCaption); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFGalleryContentViewError(void) { return @protocol(PSPDFGalleryContentViewError); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFGalleryContentViewLoading(void) { return @protocol(PSPDFGalleryContentViewLoading); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFGalleryViewDataSource(void) { return @protocol(PSPDFGalleryViewDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFGalleryViewDelegate(void) { return @protocol(PSPDFGalleryViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFImagePickerControllerDelegate(void) { return @protocol(PSPDFImagePickerControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFInitialStartingPointGesture(void) { return @protocol(PSPDFInitialStartingPointGesture); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFInlineSearchManagerDelegate(void) { return @protocol(PSPDFInlineSearchManagerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFKnobView(void) { return @protocol(PSPDFKnobView); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFLibraryDataSource(void) { return @protocol(PSPDFLibraryDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFLibraryFileSystemDataSourceDocumentProvider(void) { return @protocol(PSPDFLibraryFileSystemDataSourceDocumentProvider); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFLinkAnnotationEditingContainerViewControllerDelegate(void) { return @protocol(PSPDFLinkAnnotationEditingContainerViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFLinkAnnotationEditingViewControllerDelegate(void) { return @protocol(PSPDFLinkAnnotationEditingViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFMeasurementAnnotation(void) { return @protocol(PSPDFMeasurementAnnotation); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFMediaPlayerControllerDelegate(void) { return @protocol(PSPDFMediaPlayerControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFMultiDocumentListControllerDelegate(void) { return @protocol(PSPDFMultiDocumentListControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFMultiDocumentViewControllerDelegate(void) { return @protocol(PSPDFMultiDocumentViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFMultimediaViewController(void) { return @protocol(PSPDFMultimediaViewController); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFNetworkActivityIndicatorManager(void) { return @protocol(PSPDFNetworkActivityIndicatorManager); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFNewPageViewControllerDataSource(void) { return @protocol(PSPDFNewPageViewControllerDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFNewPageViewControllerDelegate(void) { return @protocol(PSPDFNewPageViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFNoteAnnotationViewControllerDelegate(void) { return @protocol(PSPDFNoteAnnotationViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFOutlineCellDelegate(void) { return @protocol(PSPDFOutlineCellDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFOutlineViewControllerDelegate(void) { return @protocol(PSPDFOutlineViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFOverridable(void) { return @protocol(PSPDFOverridable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPageCellImageLoading(void) { return @protocol(PSPDFPageCellImageLoading); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPageCellImageRequestToken(void) { return @protocol(PSPDFPageCellImageRequestToken); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPageControls(void) { return @protocol(PSPDFPageControls); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPageLabelViewDelegate(void) { return @protocol(PSPDFPageLabelViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPendingUndoRecorder(void) { return @protocol(PSPDFPendingUndoRecorder); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPresentationActions(void) { return @protocol(PSPDFPresentationActions); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFPresentationContext(void) { return @protocol(PSPDFPresentationContext); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFProcessorDelegate(void) { return @protocol(PSPDFProcessorDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFRemoteContentObject(void) { return @protocol(PSPDFRemoteContentObject); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFRenderManager(void) { return @protocol(PSPDFRenderManager); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFRenderTaskDelegate(void) { return @protocol(PSPDFRenderTaskDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFResizableViewDelegate(void) { return @protocol(PSPDFResizableViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFRotatable(void) { return @protocol(PSPDFRotatable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSaveViewControllerDelegate(void) { return @protocol(PSPDFSaveViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFScreenControllerDelegate(void) { return @protocol(PSPDFScreenControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFScrubberBarDelegate(void) { return @protocol(PSPDFScrubberBarDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSearchHighlightViewManagerDataSource(void) { return @protocol(PSPDFSearchHighlightViewManagerDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSearchResultViewable(void) { return @protocol(PSPDFSearchResultViewable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSearchScopeViewable(void) { return @protocol(PSPDFSearchScopeViewable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSearchStatusViewable(void) { return @protocol(PSPDFSearchStatusViewable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSearchViewControllerDelegate(void) { return @protocol(PSPDFSearchViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSegmentImageProviding(void) { return @protocol(PSPDFSegmentImageProviding); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSelectionViewDelegate(void) { return @protocol(PSPDFSelectionViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignatureContents(void) { return @protocol(PSPDFSignatureContents); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignatureCreationViewControllerDelegate(void) { return @protocol(PSPDFSignatureCreationViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignatureSelectorViewControllerDelegate(void) { return @protocol(PSPDFSignatureSelectorViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignatureStore(void) { return @protocol(PSPDFSignatureStore); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignatureViewControllerDelegate(void) { return @protocol(PSPDFSignatureViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSignedFormElementViewControllerDelegate(void) { return @protocol(PSPDFSignedFormElementViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFStatefulViewControlling(void) { return @protocol(PSPDFStatefulViewControlling); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFStatusHUDItemDelegate(void) { return @protocol(PSPDFStatusHUDItemDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFStylePreset(void) { return @protocol(PSPDFStylePreset); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFStyleable(void) { return @protocol(PSPDFStyleable); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFSystemBar(void) { return @protocol(PSPDFSystemBar); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFTabbedViewControllerDelegate(void) { return @protocol(PSPDFTabbedViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFTextSearchDelegate(void) { return @protocol(PSPDFTextSearchDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFTextSelectionViewDelegate(void) { return @protocol(PSPDFTextSelectionViewDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFTextStampViewControllerDelegate(void) { return @protocol(PSPDFTextStampViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFThumbnailBarDelegate(void) { return @protocol(PSPDFThumbnailBarDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFThumbnailViewControllerDelegate(void) { return @protocol(PSPDFThumbnailViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFUndoController(void) { return @protocol(PSPDFUndoController); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFUndoRecorder(void) { return @protocol(PSPDFUndoRecorder); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFUserInterfaceControls(void) { return @protocol(PSPDFUserInterfaceControls); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFViewControllerDelegate(void) { return @protocol(PSPDFViewControllerDelegate); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFViewModePresenter(void) { return @protocol(PSPDFViewModePresenter); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFVisiblePagesDataSource(void) { return @protocol(PSPDFVisiblePagesDataSource); }

__attribute__((visibility("default"))) __attribute__((used))
Protocol* _1l3utbs_PSPDFWebViewControllerDelegate(void) { return @protocol(PSPDFWebViewControllerDelegate); }
#undef BLOCKING_BLOCK_IMPL

#pragma clang diagnostic pop
