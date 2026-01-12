//
//  AdvistaInterestialLoader.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import "AdvistaAdLoader.h"
#import "advista/advista.h"
#import "AdvistaAdapterInterestialCustomEvent.h"


NS_ASSUME_NONNULL_BEGIN

@interface AdvistaInterestialLoader : AdvistaAdLoader

@property (nonatomic, strong) AdvistaTemplateAd *interstitialAd;
@property (nonatomic, weak) AdvistaAdapterInterestialCustomEvent *customEvent;

@end

NS_ASSUME_NONNULL_END
