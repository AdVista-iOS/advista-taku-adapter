//
//  AdvistaAdapterRewardCustomEvent.h
//  jiaadsapp
//
//  Created by AI Assistant on 2025/1/27.
//

#import <Foundation/Foundation.h>
#import <AnyThinkRewardedVideo/AnyThinkRewardedVideo.h>
#import "advista/advista.h"

@class AdvistaRewardLoader;

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaAdapterRewardCustomEvent : ATRewardedVideoCustomEvent

@property (nonatomic, weak) ATRewardedVideoCustomEvent *customEvent;
@property (nonatomic, strong) AdvistaRewardLoader *loader;

@end

NS_ASSUME_NONNULL_END

