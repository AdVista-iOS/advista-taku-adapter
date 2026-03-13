//
//  AdvistaBaseAdapter.h
//  jiaadsapp
//
//  Created by 苹果 on 2026/1/20.
//

#import <AnyThinkSDK/AnyThinkSDK.h>
#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaBaseAdapter : ATBaseMediationAdapter

//C2S flow needed
+ (NSMutableDictionary *)getC2SInfo:(NSInteger)ecpm;

@end

NS_ASSUME_NONNULL_END
