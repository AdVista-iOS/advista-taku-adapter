//
//  AdvistaInterestialLoader.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import "AdvistaAdLoader.h"
#import "advista/advista.h"
#import "AdvistaAdapterSplashCustomEvent.h"


NS_ASSUME_NONNULL_BEGIN

@interface AdvistaSplashLoader : AdvistaAdLoader

@property (nonatomic, strong) AdvistaTemplateAd *splashAd;
@property (nonatomic, weak) AdvistaAdapterSplashCustomEvent *customEvent;

@end

NS_ASSUME_NONNULL_END
