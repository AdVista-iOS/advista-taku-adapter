//
//  AdvistaNativeObject.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import "AdvistaNativeObject.h"

@interface AdvistaNativeObject ()

@property (nonatomic, strong) ATNativeAdRenderConfig *configuration;

@end

@implementation AdvistaNativeObject

- (void)registerClickableViews:(NSArray<UIView *> *)clickableViews withContainer:(UIView *)container registerArgument:(ATNativeRegisterArgument *)registerArgument {
    #ifdef DEBUG
    // 调试：确认注册回调触发与参数
    NSLog(@"[SelfRender] AdvistaNativeObject registerClickableViews ENTER. nativeAdRenderType=%ld isExpressAd=%@ adData=%@ container=%@ arg.containerView=%@ clickableCount=%lu",
          (long)self.nativeAdRenderType,
          self.isExpressAd ? @"YES" : @"NO",
          self.adData,
          container,
          registerArgument.containerView,
          (unsigned long)clickableViews.count);
    #endif

    if (self.nativeAdRenderType == ATNativeAdRenderExpress) {
        return;
    }
    
    // 确保可点击组件都能响应触摸
    container.userInteractionEnabled = YES;
    for (UIView *v in clickableViews) {
        v.userInteractionEnabled = YES;
    }
    
    UIView *targetContainer = registerArgument.containerView ?: container;
    if (!self.adData || !targetContainer) {
        return;
    }
    [self.adData registerSelfRenderViews:targetContainer clickViews:clickableViews shakeWidth:0 shakeHeight:0];
}

- (void)setNativeADConfiguration:(ATNativeAdRenderConfig *)configuration{
    self.configuration = configuration;
}

#pragma mark - 模板

- (void)templateRenderWithContainer:(UIView *)container {
}

- (void)dealloc{
    [self.adData destroy];
}


@end
