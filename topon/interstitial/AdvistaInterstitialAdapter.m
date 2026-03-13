//
//  AdvistaInterstitialAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaInterstitialAdapter.h"
#import "AdvistaInterstitialDelegate.h"
#import "advista/advista.h"

@interface AdvistaInterstitialAdapter()

@property (nonatomic, strong) AdvistaInterstitialDelegate * interstitialDelegate;

@end

@implementation AdvistaInterstitialAdapter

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
    [[AdvistaSDK sharedInstance] loadInterstitialWithParams:params listener:self.interstitialDelegate];
}


- (BOOL)adReadyInterstitialWithInfo:(nonnull NSDictionary *)info { 
    return self.interstitialAd.isReady;
}

- (void)showInterstitialInViewController:(nonnull UIViewController *)viewController { 
    [self.interstitialAd showAdInWindow:viewController.view.window];
}

#pragma mark - lazy
- (AdvistaInterstitialDelegate *)interstitialDelegate{
    if (_interstitialDelegate == nil) {
        _interstitialDelegate = [[AdvistaInterstitialDelegate alloc] init];
        _interstitialDelegate.adStatusBridge = self.adStatusBridge;
        _interstitialDelegate.adapter = self;
    }
    return _interstitialDelegate;
}

@end
