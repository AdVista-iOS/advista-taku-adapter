//
//  AdvistaSplashDelegate.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <Foundation/Foundation.h>
#import "advista/advista.h"
#import <AnyThinkSDK/AnyThinkSDK.h>

NS_ASSUME_NONNULL_BEGIN

@class AdvistaSplashAdapter;

@interface AdvistaSplashDelegate : NSObject<AdvistaAdDelegate>

@property (nonatomic, strong) ATSplashAdStatusBridge * adStatusBridge;
@property (nonatomic, weak) AdvistaSplashAdapter *adapter;

@end

NS_ASSUME_NONNULL_END
