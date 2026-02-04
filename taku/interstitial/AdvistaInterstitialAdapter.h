//
//  AdvistaInterstitialAdapter.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <Foundation/Foundation.h>
#import "AdvistaBaseAdapter.h"
#import <AnyThinkSDK/AnyThinkSDK.h>
#import "advista/advista.h"

@interface AdvistaInterstitialAdapter : AdvistaBaseAdapter <ATBaseInterstitialAdapterProtocol>

@property (nonatomic, strong) AdvistaTemplateAd *interstitialAd;

@end

