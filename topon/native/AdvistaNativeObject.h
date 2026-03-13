//
//  AdvistaNativeObject.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/21.
//

#import <AnyThinkSDK/AnyThinkSDK.h>
#import <Foundation/Foundation.h>
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaNativeObject : ATCustomNetworkNativeAd

@property (nonatomic, strong) AdvistaNativeFeedsData *adData;

@end

NS_ASSUME_NONNULL_END
