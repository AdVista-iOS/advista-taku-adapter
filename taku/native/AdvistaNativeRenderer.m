//
//  AdvistaNativeRenderer.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import "AdvistaNativeRenderer.h"
#import "AdvistaAdapterNativeCustomEvent.h"
#import "advista/advista.h"
#import <objc/runtime.h>


@interface AdvistaNativeRenderer ()

@property (nonatomic, readonly, weak) AdvistaAdapterNativeCustomEvent *customEvent;

@end

@implementation AdvistaNativeRenderer

- (void)renderOffer:(ATNativeADCache *)offer {
    [super renderOffer:offer];
    
    _customEvent = offer.assets[kATAdAssetsCustomEventKey];
    _customEvent.adView = self.ADView;
    self.ADView.customEvent = _customEvent;
    
    id value = offer.assets[kATAdAssetsCustomObjectKey];
    
    // 模板渲染
    if ([value isKindOfClass:[AdvistaTemplateAd class]]) {
        AdvistaTemplateAd *feedAd = (AdvistaTemplateAd *)value;
        feedAd.getAdView.frame = self.ADView.bounds;
        [self.ADView addSubview:feedAd.getAdView];
        feedAd.getAdView.center = CGPointMake(CGRectGetMidX(self.ADView.bounds), CGRectGetMidY(self.ADView.bounds));
    }
    
    // 自渲染
    if ([value isKindOfClass:[AdvistaNativeFeedsData class]]) {
        AdvistaNativeFeedsData *nativeAd = (AdvistaNativeFeedsData *)value;
        
        // 从 ADView 获取关联的 selfRenderView
        UIView *selfRenderView = objc_getAssociatedObject(self.ADView, @"selfRenderView");
        
        if (!selfRenderView) {
            // 如果获取不到，尝试从 ADView 获取 selfRenderView 属性
            if ([self.ADView respondsToSelector:@selector(selfRenderView)]) {
                selfRenderView = [(id)self.ADView selfRenderView];
            }
        }
        if (!selfRenderView) {
            // 如果还是获取不到，使用 ADView 本身
            selfRenderView = self.ADView;
        }
        
        NSArray *clickViews = [self.ADView clickableViews];
        
        if (clickViews && clickViews.count > 0 && selfRenderView) {
            [nativeAd registerSelfRenderViews:selfRenderView clickViews:clickViews shakeWidth:0 shakeHeight:0];
        }
    }
}

- (UIView *)getNetWorkMediaView {
    ATNativeADCache *offer = (ATNativeADCache *)self.ADView.nativeAd;
    id valueOri = offer.assets[kATAdAssetsCustomObjectKey];
    AdvistaNativeFeedsData *data = valueOri;
    if ([valueOri isKindOfClass:[AdvistaNativeFeedsData class]]) {
        if (data.getMaterialType == 1) {
            return (UIView*)data.getVideoPlayer;
        }
    }
    return nil;
}

- (BOOL)isVideoContents {
    ATNativeADCache *offer = (ATNativeADCache *)self.ADView.nativeAd;
    id valueOri = offer.assets[kATAdAssetsCustomObjectKey];
    AdvistaNativeFeedsData *data = valueOri;
    if (data) {
        return [data.adDataProxy.adType isEqual: @"1"];
    }
    return NO;
}

- (void)dealloc {
    ATNativeADCache *offer = (ATNativeADCache *)self.ADView.nativeAd;
    id valueOri = offer.assets[kATAdAssetsCustomObjectKey];
    AdvistaNativeFeedsData *data = valueOri;
    if (data) {
        [data destroy];
    }
}

@end
