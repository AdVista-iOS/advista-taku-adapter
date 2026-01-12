//
//  AdvistaRewardLoader.h
//  jiaadsapp
//
//  Created by AI Assistant on 2025/1/27.
//

#import <Foundation/Foundation.h>
#import "AdvistaAdLoader.h"
#import "advista/advista.h"
#import "AdvistaAdapterRewardCustomEvent.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaRewardLoader : AdvistaAdLoader

@property (nonatomic, strong) AdvistaTemplateAd *rewardAd;
@property (nonatomic, weak) AdvistaAdapterRewardCustomEvent *customEvent;

@end

NS_ASSUME_NONNULL_END

