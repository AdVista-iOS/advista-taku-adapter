//
//  AdvistaRewardAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import "AdvistaRewardAdapter.h"
#import "advista/advista.h"
#import "AdvistaRewardDelegate.h"

@interface AdvistaRewardAdapter()

@property (nonatomic, strong) AdvistaRewardDelegate *rewardedVideoDelegate;

@end

@implementation AdvistaRewardAdapter

- (void)loadADWithArgument:(ATAdMediationArgument *)argument{
    NSDictionary *serverInfo = argument.serverContentDic;
    NSDictionary *localInfo = argument.localInfoDic;
    NSTimeInterval tolerateTimeOut = localInfo[kATSplashExtraTolerateTimeoutKey] ? [localInfo[kATSplashExtraTolerateTimeoutKey] doubleValue] * 1000 : 5000;
    NSString *unitId = serverInfo[@"slot_id"];
    if (!unitId || unitId.length == 0) {
        return;
    }
    UIView *view;
    if ([localInfo[kATSplashExtraContainerViewKey] isKindOfClass:UIView.class]) {
        view = localInfo[kATSplashExtraContainerViewKey];
    }
    AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
    [builder setSposId:unitId];
    [builder setLoadTimeOut:tolerateTimeOut];
    [builder setShake:YES];
    [builder setMute:YES];
    AdLoadParams *params = [builder build];
    [[AdvistaSDK sharedInstance] loadRewardVideoWithParams:params listener:self.rewardedVideoDelegate];
}


- (BOOL)adReadyRewardedWithInfo:(nonnull NSDictionary *)info { 
    return self.rewardAd != nil && self.rewardAd.isReady;
}

- (void)showRewardedVideoInViewController:(nonnull UIViewController *)viewController { 
    [self.rewardAd showAdInWindow:viewController.view.window];
}

#pragma mark - lazy
- (AdvistaRewardDelegate *)rewardedVideoDelegate{
    if (_rewardedVideoDelegate == nil) {
        _rewardedVideoDelegate = [[AdvistaRewardDelegate alloc] init];
        _rewardedVideoDelegate.adStatusBridge = self.adStatusBridge;
        _rewardedVideoDelegate.adapter = self;
    }
    return _rewardedVideoDelegate;
}

@end
