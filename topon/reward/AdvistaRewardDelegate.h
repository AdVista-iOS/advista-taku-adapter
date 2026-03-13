//
//  AdvistaRewardDelegate.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <AnyThinkSDK/AnyThinkSDK.h>
#import <Foundation/Foundation.h>
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@class AdvistaRewardAdapter;

@interface AdvistaRewardDelegate : NSObject<AdvistaAdDelegate>

@property (nonatomic, strong) ATRewardedAdStatusBridge * adStatusBridge;
@property (nonatomic, weak) AdvistaRewardAdapter *adapter;

@end

NS_ASSUME_NONNULL_END
