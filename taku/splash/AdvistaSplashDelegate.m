//
//  AdvistaSplashDelegate.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaSplashDelegate.h"
#import "AdvistaSplashAdapter.h"

@implementation AdvistaSplashDelegate

- (void)onAdClicked { 
    [self.adStatusBridge atOnAdClick:nil];
}

- (void)onAdClosed {
    [self.adStatusBridge atOnAdClosed:nil];
}

- (void)onAdExposure {
    [self.adStatusBridge atOnAdShow:nil];
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSLog(@"splash ad load failed %@",errorMsg);
    NSError *error = [NSError errorWithDomain:errorMsg code:code userInfo:nil];
    [self.adStatusBridge atOnAdLoadFailed:error adExtra:nil];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad {
    NSLog(@"splash ad load success");
    self.adapter.splashAd = ad;
    [self.adStatusBridge atOnAdMetaLoadFinish:@{}];
    [self.adStatusBridge atOnSplashAdLoadedExtra:@{}];
}

- (void)onResourceReady { 
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg { 
    [self.adStatusBridge atOnAdShowFailed:[NSError errorWithDomain:errorMsg code:code userInfo:nil] extra:nil];
}

@end
