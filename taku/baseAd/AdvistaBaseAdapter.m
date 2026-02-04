//
//  AdvistaBaseAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import "AdvistaInitAdapter.h"
#import "AdvistaBaseAdapter.h"

@implementation AdvistaBaseAdapter

- (Class)initializeClassName{
    return [AdvistaInitAdapter class];
}

+ (nonnull NSMutableDictionary *)getC2SInfo:(NSInteger)ecpm {
    NSMutableDictionary *infoDic = [NSMutableDictionary dictionary];
    NSString *priceStr = [NSString stringWithFormat:@"%ld",ecpm];
    NSString *logOriginalString = [NSString stringWithFormat:@"MS:C2S Original priceStr :%@",priceStr];
    NSLog(@"YTAdTKBaseAdapter 获取到广告价格:%@",logOriginalString);
       
    if ([priceStr doubleValue] < 0) {
        priceStr = @"0";
    }
       
    [infoDic AT_setDictValue:priceStr key:ATAdSendC2SBidPriceKey];
    [infoDic AT_setDictValue:@(ATBiddingCurrencyTypeCNYCents) key:ATAdSendC2SCurrencyTypeKey];
    
    NSString *logString = [NSString stringWithFormat:@"[Network:C2S]::MS::%@",infoDic];
    NSLog(@"YTAdTKBaseAdapter 获取到C2S信息:%@",logString);

    return infoDic;
}

@end
