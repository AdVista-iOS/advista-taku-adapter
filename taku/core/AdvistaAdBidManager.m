//
//  AdvistaAdBidManager.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaAdBidManager.h"

@interface AdvistaAdBidManager ()

@property (nonatomic, strong) NSMutableDictionary *bidingAdStorageAccessor;

@end

@implementation AdvistaAdBidManager

+ (instancetype)shared {
    static AdvistaAdBidManager *manager = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[AdvistaAdBidManager alloc] init];
    });
    return manager;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        _bidingAdStorageAccessor = [NSMutableDictionary dictionary];
    }
    return self;
}

- (void)saveAdLoader:(AdvistaAdLoader *)request {
    @synchronized (self) {
        [self.bidingAdStorageAccessor setObject:request forKey:request.unitID];
    }
}

- (AdvistaAdLoader *)getAdLoaderWithUnitID:(NSString *)unitID {
    @synchronized (self) {
        return [self.bidingAdStorageAccessor objectForKey:unitID];
    }
}

- (void)removeAdLoaderWithUnitID:(NSString *)unitID {
    @synchronized (self) {
        [self.bidingAdStorageAccessor removeObjectForKey:unitID];
    }
}

//+ (void)sendWinnerNotifyWithCustomObject:(id)customObject secondPrice:(NSString *)price userInfo:(NSDictionary<NSString *,NSString *> *)userInfo {
//    id<YTAdBiddingProtocol> ytad = customObject;
//    [ytad notifyBiddingWin:price.integerValue currency:YTAdCurrencyType_CNY adnType:YTAdAdnType_OTHER_ADN ext:nil];
//}
//
//+ (void)sendLossNotifyWithCustomObject:(id)customObject lossType:(ATBiddingLossType)lossType winPrice:(NSString *)price userInfo:(NSDictionary *)userInfo {
//    id<YTAdBiddingProtocol> ytad = customObject;
//    YTAdLoseReasonType reason;
//    switch (lossType) {
//        case ATBiddingLossWithLowPriceInHB:
//            reason = YTAdLoseReasonType_PRICE_LOW;
//            break;
//        case ATBiddingLossWithBiddingTimeOut:
//            reason = YTAdLoseReasonType_LOAD_TIMEOUT;
//            break;
//        case ATBiddingLossWithExpire:
//            reason = YTAdLoseReasonType_NO_SHOWING;
//            break;
//        default:
//            reason = YTAdLoseReasonType_OTHER_REASON;
//            break;
//    }
//    
//    [ytad notifyBiddingLose:price.integerValue currency:YTAdCurrencyType_CNY adnType:YTAdAdnType_OTHER_ADN loseReason:reason ext:nil];
//}

+ (void)sendLossNotifyWithCustomObject:(nonnull id)customObject lossType:(ATBiddingLossType)lossType winPrice:(nonnull NSString *)price userInfo:(nonnull NSDictionary *)userInfo {
}

+ (void)sendWinnerNotifyWithCustomObject:(nonnull id)customObject secondPrice:(nonnull NSString *)price userInfo:(nonnull NSDictionary<NSString *,NSString *> *)userInfo {
}

@end
