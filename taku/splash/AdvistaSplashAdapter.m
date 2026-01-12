//
//  AdvistaSplashAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/11.
//

#import "AdvistaSplashAdapter.h"
#import "advista/advista.h"
#import <AnyThinkSplash/AnyThinkSplash.h>
#import "AdvistaAdapterSplashCustomEvent.h"
#import "AdvistaInitManager.h"
#import "AdvistaSplashLoader.h"

@interface AdvistaSplashAdapter() <AdvistaInitListener>

@property (nonatomic, strong) AdvistaAdapterSplashCustomEvent *event;
@property (nonatomic, strong) AdvistaSplashLoader *loader;
@property (nonatomic, strong) NSDictionary *pendingServerInfo;
@property (nonatomic, strong) NSDictionary *pendingLocalInfo;
@property (nonatomic, copy) void (^pendingLoadCompletion)(NSArray *, NSError *);
@property (nonatomic, strong) ATPlacementModel *pendingPlacementModel;
@property (nonatomic, strong) ATUnitGroupModel *pendingUnitGroupModel;
@property (nonatomic, copy) void (^pendingBidCompletion)(ATBidInfo *, NSError *);
@property (nonatomic, assign) BOOL isPendingBid;
@end

@implementation AdvistaSplashAdapter

static AdvistaSplashLoader *splashLoader = nil;
static NSMutableSet *advista_pendingAdapters;

+ (void)initialize {
    if (self == [AdvistaSplashAdapter class]) {
        advista_pendingAdapters = [NSMutableSet set];
    }
}

- (void)dealloc {
    [advista_pendingAdapters removeObject:self];
}

- (void)startBidWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
    NSString *unitId = info[@"slot_id"];
    NSTimeInterval tolerateTimeout = info[kATSplashExtraTolerateTimeoutKey] ? [info[kATSplashExtraTolerateTimeoutKey] doubleValue] : 5.0;
    splashLoader = [[AdvistaSplashLoader alloc] init];
    splashLoader.unitGroup = unitGroupModel;
    splashLoader.placementID = placementModel.placementID;
    splashLoader.unitID = unitId;
    splashLoader.tolerateTimeout = tolerateTimeout;
    splashLoader.bidCompletion = completion;
    [splashLoader beginBidAdWithInfo:info];
}

- (void)startLoadWithServerInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo completion:(void (^)(NSArray *, NSError *))completion {
    NSString *unitId = serverInfo[@"slot_id"];
    _loader = [[AdvistaSplashLoader alloc] init];
    _loader.unitID = unitId;
    AdvistaAdapterSplashCustomEvent *customEvent = [[AdvistaAdapterSplashCustomEvent alloc] initWithInfo:serverInfo localInfo:localInfo];
    customEvent.requestCompletionBlock = completion;
    customEvent.loader = _loader;
    _loader.customEvent = customEvent;
    [_loader beignLoadAdWithInfo:serverInfo localInfo:localInfo];
    _event = customEvent;
}

+ (void)bidRequestWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
    NSLog(@"AdvistaSplashLoader bidRequestWithPlacementModel");
    NSString *unitId = info[@"slot_id"];
    if (!unitId || unitId.length == 0) {
        if (completion) {
            completion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey : @"Advista SDK unit ID is missing."}]);
        }
    }
    
    if ([AdvistaInitManager sharedManager].isInitSucceed) {
        [[[self alloc] init] startBidWithPlacementModel:placementModel unitGroupModel:unitGroupModel info:info completion:completion];
        return;
    }
    AdvistaSplashAdapter *adapter = [[AdvistaSplashAdapter alloc] init];
    adapter.isPendingBid = YES;
    adapter.pendingPlacementModel = placementModel;
    adapter.pendingUnitGroupModel = unitGroupModel;
    adapter.pendingServerInfo = info;
    adapter.pendingLocalInfo = info;
    adapter.pendingBidCompletion = [completion copy];
    [advista_pendingAdapters addObject:adapter];
    [AdvistaInitManager initWithCustomInfo:info localInfo:info listener:adapter];
}


- (instancetype)initWithNetworkCustomInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
    NSLog(@"AdvistaSplashLoader initWithNetworkCustomInfo");
    self = [super init];
    if (self) {
        if (![AdvistaInitManager sharedManager].isInitSucceed) {
            [AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
            [advista_pendingAdapters addObject:self];
            _pendingServerInfo = serverInfo;
            _pendingLocalInfo = localInfo;
        }
    }
    return self;
}

- (void)loadADWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo completion:(void (^)(NSArray *, NSError *))completion {
    NSLog(@"AdvistaSplashLoader loadADWithInfo");
    NSTimeInterval tolerateTimeout = localInfo[kATSplashExtraTolerateTimeoutKey] ? [localInfo[kATSplashExtraTolerateTimeoutKey] doubleValue] : 5.0;
    
    NSString *unitId = serverInfo[@"slot_id"];
    if (!unitId || unitId.length == 0) {
        if (completion) {
            completion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey: @"Advista SDK unit ID is missing."}]);
        }
    }
    if ([AdvistaInitManager sharedManager].isInitSucceed) {
        [self startLoadWithServerInfo:serverInfo localInfo:localInfo completion:completion];
        return;
    }
    _pendingServerInfo = serverInfo;
    _pendingLocalInfo = localInfo;
    _pendingLoadCompletion = [completion copy];
    [advista_pendingAdapters addObject:self];
    [AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
}

+ (BOOL)adReadyWithCustomObject:(id)customObject info:(NSDictionary *)info {
    if ([customObject isKindOfClass:[AdvistaTemplateAd class]]) {
        AdvistaTemplateAd *templateAd = (AdvistaTemplateAd*)customObject;
        return templateAd.isReady;
    }
    return NO;
}

+ (void)showSplash:(ATSplash *)splash localInfo:(NSDictionary *)localInfo delegate:(id)delegate {
    UIWindow *window = localInfo[kATSplashExtraWindowKey];
    
//    NSDictionary *extra = splash.customEvent.localInfo;
    
//    UIView *bottomView = extra[kATSplashExtraContainerViewKey];
    
    AdvistaTemplateAd *templateAd = splash.customObject;
    AdvistaAdapterSplashCustomEvent *customEvent = (AdvistaAdapterSplashCustomEvent *)splash.customEvent;
    customEvent.delegate = delegate;
    [templateAd showAdInWindow:window];
}

- (void)onInitFailed:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
    [AdvistaInitManager sharedManager].isInitSucceed = NO;
    if (_isPendingBid && _pendingBidCompletion) {
        _pendingBidCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
    } else if (_pendingLoadCompletion) {
        _pendingLoadCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
    }
    [advista_pendingAdapters removeObject:self];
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
    [advista_pendingAdapters removeObject:self];
    _pendingBidCompletion = nil;
    _pendingLoadCompletion = nil;
}

@end
