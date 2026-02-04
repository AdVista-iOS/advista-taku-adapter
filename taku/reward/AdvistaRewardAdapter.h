//
//  AdvistaRewardAdapter.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import "AdvistaBaseAdapter.h"
#import <AnyThinkSDK/AnyThinkSDK.h>
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaRewardAdapter : AdvistaBaseAdapter<ATBaseRewardedAdapterProtocol>

@property (nonatomic, strong) AdvistaTemplateAd *rewardAd;

@end

NS_ASSUME_NONNULL_END
