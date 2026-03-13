//
//  AdvistaNativeDelegate.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import <Foundation/Foundation.h>
#import "advista/advista.h"
#import <AnyThinkSDK/AnyThinkSDK.h>
#import "AdvistaNativeAdapter.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaNativeDelegate : NSObject<AdvistaAdDelegate,AdvistaSelfRenderAdListener>

@property (nonatomic, strong) AdvistaTemplateAd *nativeAd;

@property (nonatomic,strong) ATNativeAdStatusBridge *adStatusBridge;

@property (nonatomic, weak) AdvistaNativeAdapter *adapter;

@property (nonatomic, strong) ATAdMediationArgument *adMediationArgument;


@end

NS_ASSUME_NONNULL_END
