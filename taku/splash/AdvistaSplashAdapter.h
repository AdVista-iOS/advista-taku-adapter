//
//  AdvistaSplashAdapter.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <Foundation/Foundation.h>
#import "AdvistaBaseAdapter.h"
#import "AnyThinkSDK/AnyThinkSDK.h"
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaSplashAdapter : AdvistaBaseAdapter<ATBaseSplashAdapterProtocol>

@property (nonatomic, strong) UIView * containerView;

@property (nonatomic, strong) AdvistaTemplateAd *splashAd;

@end

NS_ASSUME_NONNULL_END
