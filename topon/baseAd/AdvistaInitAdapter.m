//
//  AdvistaInitAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaInitAdapter.h"
#import "advista/advista.h"

@implementation AdvistaInitAdapter

#pragma mark - Init Ad SDK
/// - Parameter adInitArgument: server info

- (void)initWithInitArgument:(ATAdInitArgument *)adInitArgument {
    NSString *bundleId = [[NSBundle mainBundle] bundleIdentifier];
    AdvistaSDKConfig *config = [[AdvistaSDKConfig alloc]init];
    config.appId = adInitArgument.serverContentDic[@"app_id"];
    config.bundleId = bundleId;
    config.debugMode = YES;
    [[AdvistaSDK sharedInstance]setupWithConf:config listener:self];
}

#pragma mark - version

- (nullable NSString *)sdkVersion {
    return [AdvistaSDK getVersion];
}

- (nullable NSString *)adapterVersion {
    return @"1.0.0";
}

- (void)onInitFailed:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    NSError *error = [NSError errorWithDomain:[NSString stringWithFormat:@"%@ init fail",NSStringFromClass(self.class)] code:code userInfo:@{}];
    [self notificationNetworkInitFail:error];
}

- (void)onInitSuccess {
    [self notificationNetworkInitSuccess];
}

@end
