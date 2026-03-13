//
//  AdvistaInterstitialDelegate.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <Foundation/Foundation.h>
#import <advista/advista.h>
#import <AnyThinkSDK/AnyThinkSDK.h>

@class AdvistaInterstitialAdapter;

@interface AdvistaInterstitialDelegate : NSObject<AdvistaAdDelegate>

@property (nonatomic, strong) ATInterstitialAdStatusBridge * adStatusBridge;
@property (nonatomic, weak) AdvistaInterstitialAdapter *adapter;

@end

