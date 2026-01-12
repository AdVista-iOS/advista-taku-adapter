//
//  AdvistaAdBidManager.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import <AnyThinkSDK/AnyThinkSDK.h>
#import "AdvistaAdLoader.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaAdBidManager : NSObject

+ (instancetype)shared;

//- (void)saveAdLoader:(AdvistsaAdLoader *)request;
//
//- (AdvistsaAdLoader *)getAdLoaderWithUnitID:(NSString *)unitID;
//
//- (void)removeAdLoaderWithUnitID:(NSString *)unitID;
//
//+ (void)sendWinnerNotifyWithCustomObject:(id)customObject secondPrice:(NSString*)price userInfo:(NSDictionary<NSString *, NSString *> *)userInfo;
//
//+ (void)sendLossNotifyWithCustomObject:(id)customObject lossType:(ATBiddingLossType)lossType winPrice:(NSString *)price userInfo:(NSDictionary *)userInfo;

@end

NS_ASSUME_NONNULL_END
