//
//  AdvistaSplashAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaSplashAdapter.h"
#import "AdvistaSplashDelegate.h"
#import "advista/advista.h"

@interface AdvistaSplashAdapter()

@property (nonatomic, strong) AdvistaSplashDelegate *splashDelegate;

@end

@implementation AdvistaSplashAdapter

- (void)loadADWithArgument:(ATAdMediationArgument *)argument{
    NSDictionary *serverInfo = argument.serverContentDic;
    NSDictionary *localInfo = argument.localInfoDic;
    NSTimeInterval tolerateTimeOut = localInfo[kATSplashExtraTolerateTimeoutKey] ? [localInfo[kATSplashExtraTolerateTimeoutKey] doubleValue] * 1000 : 5000;
    NSString *unitId = serverInfo[@"slot_id"];
    NSLog(@"start load taku splash id = %@",unitId);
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
    [[AdvistaSDK sharedInstance] loadSplashAdWithParams:params customBottomView:view listener:self.splashDelegate];
}

#pragma mark - Ad show

- (void)showSplashAdInWindow:(UIWindow *)window inViewController:(UIViewController *)inViewController parameter:(NSDictionary *)parameter {
    [self.splashAd showAdInWindow:window];
}

#pragma mark - Ad ready

- (BOOL)adReadySplashWithInfo:(NSDictionary *)info {
    return true;
}

#pragma mark - lazy
- (AdvistaSplashDelegate *)splashDelegate{
    if (_splashDelegate == nil) {
        _splashDelegate = [[AdvistaSplashDelegate alloc] init];
        _splashDelegate.adStatusBridge = self.adStatusBridge;
        _splashDelegate.adapter = self;
    }
    return _splashDelegate;
}

@end
