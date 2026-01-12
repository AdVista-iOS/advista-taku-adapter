//
//  AdvistaNativeLoader.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import "AdvistaAdLoader.h"
#import <AnyThinkNative/AnyThinkNative.h>
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaNativeLoader : AdvistaAdLoader

@property (nonatomic, weak) ATNativeADCustomEvent *customEvent;

@property (nonatomic, strong) AdvistaTemplateAd *feedsAd;
@property (nonatomic, strong) AdvistaNativeFeedsData *selfRenderAd;


@end

NS_ASSUME_NONNULL_END
