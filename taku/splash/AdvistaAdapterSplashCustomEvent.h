//
//  AdvistaAdapterSplashCustomEvent.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/11.
//

#import <Foundation/Foundation.h>
#import <AnyThinkSplash/AnyThinkSplash.h>

@class AdvistaSplashLoader;

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaAdapterSplashCustomEvent : ATSplashCustomEvent

@property (nonatomic, weak) ATSplashCustomEvent *customEvent;
@property (nonatomic, strong) AdvistaSplashLoader *loader;

@end

NS_ASSUME_NONNULL_END
