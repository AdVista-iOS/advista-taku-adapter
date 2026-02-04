//
//  AdvistaNativeDelegate.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import "AdvistaNativeDelegate.h"
#import "AdvistaBaseAdapter.h"
#import "AdvistaNativeObject.h"
#import "advista/advista.h"
#import "AdvistaNativeVideoPlayerView.h"


@implementation AdvistaNativeDelegate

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
    self.nativeAd = ad;
    [self.nativeAd renderAdView];
}

- (void)onResourceReady {
    NSMutableArray *offerArray = [NSMutableArray array];
    NSInteger ecpm = [self.nativeAd getECPM];
    NSDictionary *infoDic = [AdvistaBaseAdapter getC2SInfo:ecpm];
    UIView *nativeAdView = self.nativeAd.getAdView;
    AdvistaNativeObject *nativeObject = [[AdvistaNativeObject alloc] init];
    nativeObject.templateView = nativeAdView;
    nativeObject.nativeAdRenderType = ATNativeAdRenderExpress;
    nativeObject.nativeExpressAdViewWidth = nativeAdView.frame.size.width;
    nativeObject.nativeExpressAdViewHeight = nativeAdView.frame.size.height;
    
    [offerArray addObject:nativeObject];
    [self.adStatusBridge atOnNativeAdLoadedArray:offerArray adExtra:infoDic];
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg { 
    [self.adStatusBridge atOnAdShowFailed:[NSError errorWithDomain:errorMsg code:code userInfo:nil] extra:nil];
}

- (void)onSelfRenderAdClicked { 
    [self.adStatusBridge atOnAdClick:nil];
}

- (void)onSelfRenderAdClosed { 
    [self.adStatusBridge atOnAdClosed:nil];
}

- (void)onSelfRenderAdExposure { 
    [self.adStatusBridge atOnAdShow:nil];
}

- (void)onSelfRenderAdExposureFailed:(NSInteger)code message:(NSString *)message { 
    [self.adStatusBridge atOnAdShowFailed:[NSError errorWithDomain:message code:code userInfo:nil] extra:nil];
}

- (void)onSelfRenderAdLoadError:(NSInteger)code message:(NSString *)message { 
    [self.adStatusBridge atOnAdLoadFailed:[NSError errorWithDomain:message code:code userInfo:nil] adExtra:nil];
}

- (void)onSelfRenderAdLoaded:(AdvistaNativeFeedsData *)nativeFeedsData { 
    NSMutableArray *offerArray = [NSMutableArray array];
    NSInteger ecpm = nativeFeedsData.getECPM;
    NSDictionary *infoDic = [AdvistaBaseAdapter getC2SInfo:ecpm];
    AdvistaNativeObject *nativeObject = [[AdvistaNativeObject alloc] init];
    nativeObject.adData = nativeFeedsData;
    nativeObject.nativeAdRenderType = ATNativeAdRenderSelfRender;
    nativeObject.title = nativeFeedsData.getTitle;
    nativeObject.mainText = nativeFeedsData.getDesc;
    nativeObject.ctaText = nativeFeedsData.getCtaText;
    nativeObject.iconUrl = nativeFeedsData.getLogoBitmap;
    nativeObject.imageUrl = nativeFeedsData.getImageUrl;
    nativeObject.videoUrl = nativeFeedsData.getVideoUrl;
    nativeObject.logoUrl = nativeFeedsData.getIconUrl;
    
    if (nativeFeedsData.getMaterialType == 1) {
        nativeObject.isVideoContents = YES;
        nativeObject.mediaView = nativeFeedsData.getVideoPlayer;
    }
    [offerArray addObject:nativeObject];
    [self.adStatusBridge atOnNativeAdLoadedArray:offerArray adExtra:infoDic];
}

@end
