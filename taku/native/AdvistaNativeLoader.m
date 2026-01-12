//
//  AdvistaNativeLoader.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaNativeLoader.h"
#import "advista/advista.h"

@interface AdvistaNativeLoader ()<AdvistaAdDelegate,AdvistaSelfRenderAdListener>
@property (nonatomic, strong) NSMutableArray *assets;
@end

@implementation AdvistaNativeLoader


- (void)beginBidAdWithInfo:(NSDictionary *)info {
    NSInteger layoutType = [info[@"unit_type"] integerValue];// 渲染方式 1:模板渲染 0 自渲染
    
    if (layoutType == 0) {
        AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
        [builder setMute:YES];
        [builder setShake:YES];
        [builder setSposId:self.unitID];
        [builder setSizeToFit:YES];
        CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
        CGSize adSize = CGSizeMake(screenWidth, 0);
        [builder setAdSize:adSize];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadNativeAdWithParams:params listener:self];
    } else if (layoutType == 1) {
        AdLoadParamsBuilder* builder = [[AdLoadParamsBuilder alloc]init];
        [builder setSposId:self.unitID];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadSelfRenderAdWithParams:params listener:self];
    }
}

- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    NSInteger layoutType = [serverInfo[@"unit_type"] integerValue];// 渲染方式 0:模板渲染 1 自渲染
    
    if (layoutType == 0) {
        AdLoadParamsBuilder *builder = [[AdLoadParamsBuilder alloc]init];
        [builder setMute:YES];
        [builder setShake:YES];
        [builder setSposId:self.unitID];
        [builder setSizeToFit:YES];
        CGFloat screenWidth = [UIScreen mainScreen].bounds.size.width;
        CGSize adSize = CGSizeMake(screenWidth, 0);
        [builder setAdSize:adSize];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadNativeAdWithParams:params listener:self];
    } else if (layoutType == 1) {
        AdLoadParamsBuilder* builder = [[AdLoadParamsBuilder alloc]init];
        [builder setSposId:self.unitID];
        AdLoadParams *params = builder.build;
        [[AdvistaSDK sharedInstance] loadSelfRenderAdWithParams:params listener:self];
    }
}

- (void)onAdClicked { 
    [self.customEvent trackNativeAdClick];
}

- (void)onAdClosed { 
    [self.customEvent trackNativeAdClosed];
}

- (void)onAdExposure { 
    [self.customEvent trackNativeAdImpression];
}

- (void)onAdFailedToLoad:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey :errorMsg}];
    [self.customEvent trackNativeAdLoadFailed:error];
}

- (void)onAdLoaded:(nonnull AdvistaTemplateAd *)ad {
    if (ad) {
        _feedsAd = ad;
    } else {
        NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey : @"无广告填充"}];
        [self.customEvent trackNativeAdLoadFailed:error];
    }
}

- (void)onResourceReady {
    if (_feedsAd) {
        NSMutableArray* assets = [NSMutableArray array];
        
        NSMutableDictionary *asset = [NSMutableDictionary dictionary];
        [asset setValue:self.customEvent forKey:kATAdAssetsCustomEventKey];
        [asset setValue:_feedsAd forKey:kATAdAssetsCustomObjectKey];
        [asset setValue:@(YES) forKey:kATNativeADAssetsIsExpressAdKey];
        [assets addObject:asset];
        
        [self doHandleTemplateBidSuccess:_feedsAd];
        [self.customEvent trackNativeAdLoaded:assets];
    }
}

- (void)onShowError:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg { 
    
}


#pragma selfRenderAd

- (void)onSelfRenderAdClicked {
    [self.customEvent trackNativeAdClick];
}

- (void)onSelfRenderAdClosed {
    [self.customEvent trackNativeAdClosed];
}

- (void)onSelfRenderAdExposure {
    [self.customEvent trackNativeAdImpression];
}

- (void)onSelfRenderAdExposureFailed:(NSInteger)code message:(NSString *)message {
}

- (void)onSelfRenderAdLoadError:(NSInteger)code message:(NSString *)message {
    NSError *error = [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey : message}];
    [self.customEvent trackNativeAdLoadFailed:error];
}

- (void)onSelfRenderAdLoaded:(AdvistaNativeFeedsData *)nativeFeedsData {
    if (!nativeFeedsData) {
        return;
    }
    
    NSMutableArray* assets = [NSMutableArray array];
    NSMutableDictionary *asset = [NSMutableDictionary dictionary];
    
    [asset setValue:self.customEvent forKey:kATAdAssetsCustomEventKey];
    [asset setValue:nativeFeedsData forKey:kATAdAssetsCustomObjectKey];
    [asset setValue:@(NO) forKey:kATNativeADAssetsIsExpressAdKey];
    
    [asset setValue:nativeFeedsData.getTitle forKey:kATNativeADAssetsMainTitleKey];
    [asset setValue:nativeFeedsData.getDesc forKey:kATNativeADAssetsMainTextKey];
//    [asset setValue:nativeFeedsData.getIconUrl forKey:kATNativeADAssetsLogoURLKey];
    [asset setValue:nativeFeedsData.getImageUrl forKey:kATNativeADAssetsImageURLKey];
    [asset setValue:nativeFeedsData.getCtaText forKey:kATNativeADAssetsCTATextKey];
    if ([nativeFeedsData getMaterialType] == 1) {
        [asset setValue:@(YES) forKey:kATNativeADAssetsContainsVideoFlag];
    }
    [asset setValue:[nativeFeedsData getLogoBitmap] forKey:kATNativeADAssetsLogoURLKey];
    [assets addObject:asset];
    
    [self doHandleSelfRenderBidSuccess:nativeFeedsData];
    _assets = assets;
    [self.customEvent trackNativeAdLoaded:assets];
}

- (void)doHandleTemplateBidSuccess:(AdvistaTemplateAd *)ad {
    if (self.bidCompletion) {
        ATBidInfo *bidInfo = [ATBidInfo bidInfoC2SWithPlacementID:self.placementID unitGroupUnitID:self.unitGroup.unitID adapterClassString:self.unitGroup.adapterClassString price:@(ad.getECPM).stringValue currencyType:ATBiddingCurrencyTypeCNYCents expirationInterval:self.unitGroup.networkTimeout customObject:ad];
        self.bidCompletion(bidInfo, nil);
    }
}

- (void)doHandleSelfRenderBidSuccess:(AdvistaNativeFeedsData *)ad {
    if (self.bidCompletion) {
        ATBidInfo *bidInfo = [ATBidInfo bidInfoC2SWithPlacementID:self.placementID unitGroupUnitID:self.unitGroup.unitID adapterClassString:self.unitGroup.adapterClassString price:@(ad.getECPM).stringValue currencyType:ATBiddingCurrencyTypeCNYCents expirationInterval:self.unitGroup.networkTimeout customObject:ad];
        self.bidCompletion(bidInfo, nil);
    }
}

@end
