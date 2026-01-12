//
//  AdvistaInterestialLoader.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaSplashLoader.h"
#import "advista/advista.h"

@interface AdvistaSplashLoader ()<AdvistaAdDelegate>

@property (nonatomic,weak) UIView *containerView;

@end

@implementation AdvistaSplashLoader

- (void)beginBidAdWithInfo:(NSDictionary *)info {
    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
    _containerView = info[kATSplashExtraContainerViewKey];
    [builder setSposId:self.unitID];
    [builder setLoadTimeOut:5000];
    [builder setShake:YES];
    [builder setMute:YES];
    AdLoadParams *params = [builder build];
    [[AdvistaSDK sharedInstance] loadSplashAdWithParams:params customBottomView:_containerView listener:self];
}

- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    if (_splashAd) {
        if (_splashAd.isReady) {
            [self.customEvent trackSplashAdLoaded:_splashAd adExtra:nil];
        } else {
            [self.customEvent trackSplashAdLoadFailed:[NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{
                NSLocalizedDescriptionKey : @"广告已失效"
            }]];
        }
    } else {
        AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
        _containerView = serverInfo[kATSplashExtraContainerViewKey];
        [builder setSposId:self.unitID];
        [builder setLoadTimeOut:5000];
        [builder setShake:YES];
        [builder setMute:YES];
        AdLoadParams *params = [builder build];
        [[AdvistaSDK sharedInstance] loadSplashAdWithParams:params customBottomView:_containerView listener:self];
    }
}


- (void)onAdClicked {
    [self.customEvent trackSplashAdClick];
}

- (void)onAdClosed {
    [self.customEvent trackSplashAdClosed:nil];
}

- (void)onAdExposure {
    [self.customEvent trackSplashAdShow];
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{
        NSLocalizedDescriptionKey :errorMsg
    }];
    [self doHandleBidError:error];
    
    [self.customEvent trackSplashAdLoadFailed:error];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad {
    [self doHandleBidSuccess:ad];
    
    [self.customEvent trackSplashAdLoaded:ad];
}

- (void)onResourceReady {
    
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{
        NSLocalizedDescriptionKey :errorMsg
    }];
    [self.customEvent trackSplashAdShowFailed:error];
}

@end
