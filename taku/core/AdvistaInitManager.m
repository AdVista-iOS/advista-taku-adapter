//
//  AdvistaInitManager.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaInitManager.h"
#import "advista/advista.h"

@interface AdvistaInitManager ()
@end

@implementation AdvistaInitManager

+ (instancetype)sharedManager {
    static AdvistaInitManager *sharedManager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedManager = [[AdvistaInitManager alloc] init];
    });
    return sharedManager;
}

+ (void)initWithCustomInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    // 兼容旧接口：不设置 listener，由调用者（如 SplashAdapter）接收回调
    if ([AdvistaInitManager sharedManager].isInitSucceed) { return; }
    NSString *appId = serverInfo[@"app_id"];
    [self initAdvistaSdk:appId listener:nil];
}

+ (void)initWithCustomInfo:(NSDictionary *)serverInfo
                 localInfo:(NSDictionary *)localInfo
                  listener:(id<AdvistaInitListener>)listener {
    if ([AdvistaInitManager sharedManager].isInitSucceed) { return; }
    NSString *appId = serverInfo[@"app_id"];
    [self initAdvistaSdk:appId listener:listener];
}

+ (void)initAdvistaSdk:(NSString *)appId listener:(id<AdvistaInitListener>)listener {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        NSString *bundleId = [[NSBundle mainBundle] bundleIdentifier];
        AdvistaSDKConfig *config = [[AdvistaSDKConfig alloc]init];
        config.appId = appId;
        config.bundleId = bundleId;
        config.debugMode = YES;
        [[AdvistaSDK sharedInstance]setupWithConf:config listener:listener];
    });
}

- (NSString *)versionsString {
    return AdvistaSDK.getVersion;
}

// 由业务方提供 listener（如 SplashAdapter），本类不再实现 AdvistaInitListener

@end
