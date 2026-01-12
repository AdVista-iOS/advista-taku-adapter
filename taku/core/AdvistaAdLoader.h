//
//  AdvistaAdLoader.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import "advista/advista.h"
#import <AnyThinkSDK/AnyThinkSDK.h>

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaAdLoader : NSObject 

@property(nonatomic, strong) id customObject;

@property(nonatomic, strong) ATUnitGroupModel *unitGroup;
@property(nonatomic, copy) NSString *unitID;

@property(nonatomic, copy) NSString *placementID;

@property (nonatomic, copy) void(^bidCompletion)( ATBidInfo * _Nullable bidInfo,  NSError * _Nullable error);

@property (nonatomic, copy) void (^loadCompletion)(NSArray<NSDictionary *> *, NSError *);
@property (nonatomic, assign) NSTimeInterval tolerateTimeout;

- (void)beginBidAdWithInfo:(NSDictionary *)info;
- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo;

- (void)doHandleBidSuccess:(AdvistaTemplateAd *)ad;
- (void)doHandleBidError:(NSError *)error;

@end

NS_ASSUME_NONNULL_END
