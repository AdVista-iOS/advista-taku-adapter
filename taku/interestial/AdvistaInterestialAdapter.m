//
//  AdvistaInterestialAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import "AdvistaInterestialAdapter.h"
#import "advista/advista.h"
#import "AdvistaAdapterInterestialCustomEvent.h"
#import "AdvistaInitManager.h"
#import "AdvistaInterestialLoader.h"
//#import "AdvistaAdBidManager.h"

@interface AdvistaInterestialAdapter() <AdvistaInitListener>

@property (nonatomic, strong) AdvistaAdapterInterestialCustomEvent *event;
@property (nonatomic, strong) AdvistaInterestialLoader *loader;
@property (nonatomic, strong) NSDictionary *pendingServerInfo;
@property (nonatomic, strong) NSDictionary *pendingLocalInfo;
@property (nonatomic, copy) void (^pendingLoadCompletion)(NSArray *, NSError *);
@property (nonatomic, strong) ATPlacementModel *pendingPlacementModel;
@property (nonatomic, strong) ATUnitGroupModel *pendingUnitGroupModel;
@property (nonatomic, copy) void (^pendingBidCompletion)(ATBidInfo *, NSError *);
@property (nonatomic, assign) BOOL isPendingBid;

@end

@implementation AdvistaInterestialAdapter

static AdvistaInterestialLoader *interestialLoader = nil;
static NSMutableSet *advista_pendingInterestialAdapters;

+ (void)initialize {
    if (self == [AdvistaInterestialAdapter class]) {
        advista_pendingInterestialAdapters = [NSMutableSet set];
    }
}

- (void)dealloc {
    [advista_pendingInterestialAdapters removeObject:self];
}

- (void)startBidWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
    NSString *unitId = info[@"slot_id"];
    interestialLoader = [[AdvistaInterestialLoader alloc] init];
    interestialLoader.unitGroup = unitGroupModel;
    interestialLoader.placementID = placementModel.placementID;
    interestialLoader.unitID = unitId;
    interestialLoader.bidCompletion = completion;
    [interestialLoader beginBidAdWithInfo:info];
}

- (void)startLoadWithServerInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo completion:(void (^)(NSArray *, NSError *))completion {
    NSString *unitId = serverInfo[@"slot_id"];
    self.loader = [[AdvistaInterestialLoader alloc] init];
    self.loader.unitID = unitId;
    AdvistaAdapterInterestialCustomEvent * customEvent = [[AdvistaAdapterInterestialCustomEvent alloc] initWithInfo:serverInfo localInfo:localInfo];
    customEvent.requestCompletionBlock = completion;
    customEvent.loader = self.loader;
    self.loader.customEvent = customEvent;
    [self.loader beignLoadAdWithInfo:serverInfo localInfo:localInfo];
    _event = customEvent;
}

+ (void)bidRequestWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
    
    NSString *unitId = info[@"slot_id"];
    if (!unitId) {
        if (completion) {
            completion(nil,[NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey : @"Advista SDK unit ID is missing."}]);
        }
        return;
    }
    
    if ([AdvistaInitManager sharedManager].isInitSucceed) {
        [[[self alloc] init] startBidWithPlacementModel:placementModel unitGroupModel:unitGroupModel info:info completion:completion];
        return;
    }
    AdvistaInterestialAdapter *adapter = [[AdvistaInterestialAdapter alloc] init];
    adapter.isPendingBid = YES;
    adapter.pendingPlacementModel = placementModel;
    adapter.pendingUnitGroupModel = unitGroupModel;
    adapter.pendingServerInfo = info;
    adapter.pendingLocalInfo = info;
    adapter.pendingBidCompletion = [completion copy];
    [advista_pendingInterestialAdapters addObject:adapter];
    [AdvistaInitManager initWithCustomInfo:info localInfo:info listener:adapter];
//    [YTTKAdBidManager.shared saveAdLoader:loader];

}

- (instancetype)initWithNetworkCustomInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    self = [super init];
    if (self) {
        if (![AdvistaInitManager sharedManager].isInitSucceed) {
            [AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
            [advista_pendingInterestialAdapters addObject:self];
            _pendingServerInfo = serverInfo;
            _pendingLocalInfo = localInfo;
        }
    }
    return self;
}

- (void)loadADWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo completion:(void (^)(NSArray *, NSError *))completion {
    NSString *unitId = serverInfo[@"slot_id"];
    if (!unitId || unitId.length == 0) {
        if (completion) {
            completion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey: @"Advista SDK unit ID is missing."}]);
        }
        return;
    }
    if ([AdvistaInitManager sharedManager].isInitSucceed) {
        [self startLoadWithServerInfo:serverInfo localInfo:localInfo completion:completion];
        return;
    }
    _pendingServerInfo = serverInfo;
    _pendingLocalInfo = localInfo;
    _pendingLoadCompletion = [completion copy];
    [advista_pendingInterestialAdapters addObject:self];
    [AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
}

+ (BOOL)adReadyWithCustomObject:(id)customObject info:(NSDictionary *)info {
    if ([customObject isKindOfClass:[AdvistaTemplateAd class]]) {
        AdvistaTemplateAd *templateAd = (AdvistaTemplateAd*)customObject;
        return templateAd.isReady;
    }
    return NO;
}

+ (void)showInterstitial:(ATInterstitial *)interstitial inViewController:(UIViewController *)viewController delegate:(id)delegate {
    interstitial.customEvent.delegate = delegate;
    AdvistaTemplateAd *interstitialAd = interstitial.customObject;
    [interstitialAd showAdInWindow:viewController.view.window];
}

- (void)onInitFailed:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    [AdvistaInitManager sharedManager].isInitSucceed = NO;
    if (_isPendingBid && _pendingBidCompletion) {
        _pendingBidCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
    } else if (_pendingLoadCompletion) {
        _pendingLoadCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
    }
    [advista_pendingInterestialAdapters removeObject:self];
    _pendingBidCompletion = nil;
    _pendingLoadCompletion = nil;
}

- (void)onInitSuccess {
    [AdvistaInitManager sharedManager].isInitSucceed = YES;
    if (_isPendingBid && _pendingBidCompletion && _pendingPlacementModel && _pendingUnitGroupModel && _pendingServerInfo) {
        [self startBidWithPlacementModel:_pendingPlacementModel unitGroupModel:_pendingUnitGroupModel info:_pendingServerInfo completion:_pendingBidCompletion];
    } else if (_pendingServerInfo && _pendingLocalInfo && _pendingLoadCompletion) {
        [self startLoadWithServerInfo:_pendingServerInfo localInfo:_pendingLocalInfo completion:_pendingLoadCompletion];
    }
    [advista_pendingInterestialAdapters removeObject:self];
    _pendingBidCompletion = nil;
    _pendingLoadCompletion = nil;
}


@end
