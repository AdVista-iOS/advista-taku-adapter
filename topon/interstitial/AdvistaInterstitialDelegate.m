//
//  AdvistaInterstitialDelegate.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaInterstitialDelegate.h"
#import "AdvistaInterstitialAdapter.h"

@implementation AdvistaInterstitialDelegate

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
    [self.adStatusBridge atOnAdLoadFailed:[NSError errorWithDomain:errorMsg code:code userInfo:nil] adExtra:nil];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad { 
    self.adapter.interstitialAd = ad;
    [self.adStatusBridge atOnInterstitialAdLoadedExtra:@{}];
}

- (void)onResourceReady { 
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg { 
    [self.adStatusBridge atOnAdShowFailed:[NSError errorWithDomain:errorMsg code:code userInfo:nil] extra:nil];
}

@end
