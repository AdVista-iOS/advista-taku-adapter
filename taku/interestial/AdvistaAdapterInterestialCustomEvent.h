//
//  AdvistaAdapterInterestialCustomEvent.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import <AnyThinkInterstitial/AnyThinkInterstitial.h>
#import "advista/advista.h"

@class AdvistaInterestialLoader;

NS_ASSUME_NONNULL_BEGIN


@interface AdvistaAdapterInterestialCustomEvent : ATInterstitialCustomEvent

@property (nonatomic, weak) ATInterstitialCustomEvent *customEvent;
@property (nonatomic, strong) AdvistaInterestialLoader *loader;

@end

NS_ASSUME_NONNULL_END
