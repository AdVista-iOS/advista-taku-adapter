//
//  AdvistaNativeAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import "AdvistaNativeAdapter.h"
#import "advista/advista.h"
#import "AdvistaNativeDelegate.h"

@interface AdvistaNativeAdapter ()

@property (nonatomic, strong) AdvistaNativeDelegate *nativeDelegate;

@end

@implementation AdvistaNativeAdapter

- (void)loadADWithArgument:(ATAdMediationArgument *)argument{
    NSDictionary *serverInfo = argument.serverContentDic;
    NSDictionary *localInfo = argument.localInfoDic;
    NSInteger layoutType = [serverInfo[@"unit_type"] integerValue];// 渲染方式 1:模板渲染 0 自渲染
    NSTimeInterval tolerateTimeOut = localInfo[kATSplashExtraTolerateTimeoutKey] ? [localInfo[kATSplashExtraTolerateTimeoutKey] doubleValue] * 1000 : 5000;
    NSString *unitId = serverInfo[@"slot_id"];
    if (!unitId || unitId.length == 0) {
        return;
    }
    UIView *view;
    if ([localInfo[kATSplashExtraContainerViewKey] isKindOfClass:UIView.class]) {
        view = localInfo[kATSplashExtraContainerViewKey];
    }
    if (layoutType == 0) {
        AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
        [builder setMute:YES];
        [builder setShake:YES];
        [builder setSposId:unitId];
        [builder setSizeToFit:YES];
        CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
        CGSize adSize = CGSizeMake(screenWidth, 0);
        [builder setAdSize:adSize];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadNativeAdWithParams:params listener:self.nativeDelegate];
    } else if (layoutType == 1) {
        AdLoadParamsBuilder* builder = [[AdLoadParamsBuilder alloc]init];
        [builder setSposId:unitId];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadSelfRenderAdWithParams:params listener:self.nativeDelegate];
    }
}


#pragma mark - lazy

- (AdvistaNativeDelegate *)nativeDelegate {
    if (_nativeDelegate == nil) {
        _nativeDelegate = [[AdvistaNativeDelegate alloc] init];
        _nativeDelegate.adStatusBridge = self.adStatusBridge;
        _nativeDelegate.adapter = self;
    }
    return _nativeDelegate;
}

@end
