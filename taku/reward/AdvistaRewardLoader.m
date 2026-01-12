//
//  AdvistaRewardLoader.m
//  jiaadsapp
//
//  Created by AI Assistant on 2025/1/27.
//

#import "AdvistaRewardLoader.h"
#import "advista/advista.h"

@interface AdvistaRewardLoader ()<AdvistaAdDelegate>

@end

@implementation AdvistaRewardLoader

- (void)beginBidAdWithInfo:(NSDictionary *)info {
    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
    [builder setSposId:self.unitID];
    [builder setLoadTimeOut:5000];
    [builder setShake:YES];
    [builder setMute:YES];
    AdLoadParams *params = [builder build];
    [[AdvistaSDK sharedInstance] loadRewardVideoWithParams:params listener:self];
}

- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    if (_rewardAd) {
        if (_rewardAd.isReady) {
            [self.customEvent trackRewardedVideoAdLoaded:_rewardAd adExtra:nil];
        } else {
            [self.customEvent trackRewardedVideoAdLoadFailed:[NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{
                NSLocalizedDescriptionKey : @"广告已失效"
            }]];
        }
    } else {
        AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
        [builder setSposId:self.unitID];
        [builder setLoadTimeOut:5000];
        [builder setShake:YES];
        [builder setMute:YES];
        AdLoadParams *params = [builder build];
        [[AdvistaSDK sharedInstance] loadRewardVideoWithParams:params listener:self];
    }
}

- (void)onAdClicked {
    [self.customEvent trackRewardedVideoAdClick];
}

- (void)onAdClosed {
    [self.customEvent trackRewardedVideoAdCloseRewarded:YES];
}

- (void)onAdExposure {
    [self.customEvent trackRewardedVideoAdShow];
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{
        NSLocalizedDescriptionKey :errorMsg
    }];
    [self doHandleBidError:error];
    
    [self.customEvent trackRewardedVideoAdLoadFailed:error];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad {
    _rewardAd = ad;
    [self doHandleBidSuccess:ad];
    
    [self.customEvent trackRewardedVideoAdLoaded:ad adExtra:nil];
}

- (void)onResourceReady {
    
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    
}

- (void)onRewardVerify:(AdvistaRewardInfo *)rewardInfo {
    // 激励视频奖励验证结果
    if (rewardInfo.rewardValid) {
        [self.customEvent trackRewardedVideoAdRewarded];
    }
}

@end

