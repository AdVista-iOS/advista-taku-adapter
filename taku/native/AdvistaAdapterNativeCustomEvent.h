//
//  AdvistaAdapterNativeCustomEvent.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import <AnyThinkNative/AnyThinkNative.h>
#import "advista/advista.h"
#import <AnyThinkSDK/AnyThinkSDK.h>


NS_ASSUME_NONNULL_BEGIN

@class AdvistaNativeLoader;
@interface AdvistaAdapterNativeCustomEvent : ATNativeADCustomEvent

@property (nonatomic, strong) AdvistaNativeLoader *loader;

@end

NS_ASSUME_NONNULL_END
