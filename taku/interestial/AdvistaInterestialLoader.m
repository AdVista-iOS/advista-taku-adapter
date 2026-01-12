//
//  AdvistaInterestialLoader.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaInterestialLoader.h"
#import "advista/advista.h"

@interface AdvistaInterestialLoader ()<AdvistaAdDelegate>

@end

@implementation AdvistaInterestialLoader

- (void)beginBidAdWithInfo:(NSDictionary *)info {
    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
    [builder setSposId:self.unitID];
    [builder setLoadTimeOut:5000];
    [builder setShake:YES];
    [builder setMute:YES];
    AdLoadParams *params = [builder build];
    [[AdvistaSDK sharedInstance] loadInterstitialWithParams:params listener:self];
}

- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    if (_interstitialAd) {
        if (_interstitialAd.isReady) {
            [self.customEvent trackInterstitialAdLoaded:_interstitialAd adExtra:nil];
        } else {
            [self.customEvent trackInterstitialAdLoadFailed:[NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{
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
        [[AdvistaSDK sharedInstance] loadInterstitialWithParams:params listener:self];
    }
}


- (void)onAdClicked { 
    [self.customEvent trackInterstitialAdClick];
}

- (void)onAdClosed { 
    [self.customEvent trackInterstitialAdClose:nil];
}

- (void)onAdExposure { 
    [self.customEvent trackInterstitialAdShow];
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{
        NSLocalizedDescriptionKey :errorMsg
    }];
    [self doHandleBidError:error];
    
    [self.customEvent trackInterstitialAdLoadFailed:error];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad {
    [self doHandleBidSuccess:ad];
    
    [self.customEvent trackInterstitialAdLoaded:ad adExtra:nil];
}

- (void)onResourceReady { 
    
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg { 
    
}

@end
