//
//  AdvistaNativeAdapter.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import "AdvistaNativeAdapter.h"
#import "advista/advista.h"
#import "AdvistaAdapterNativeCustomEvent.h"
#import "AdvistaNativeRenderer.h"
#import "AdvistaNativeLoader.h"
#import "AdvistaInitManager.h"

@interface AdvistaNativeAdapter() <AdvistaInitListener>

@property (nonatomic, strong) AdvistaAdapterNativeCustomEvent *event;
@property (nonatomic, strong) AdvistaNativeLoader *loader;
@property (nonatomic, strong) NSDictionary *pendingServerInfo;
@property (nonatomic, strong) NSDictionary *pendingLocalInfo;
@property (nonatomic, copy) void (^pendingLoadCompletion)(NSArray *, NSError *);
@property (nonatomic, strong) ATPlacementModel *pendingPlacementModel;
@property (nonatomic, strong) ATUnitGroupModel *pendingUnitGroupModel;
@property (nonatomic, copy) void (^pendingBidCompletion)(ATBidInfo *, NSError *);
@property (nonatomic, assign) BOOL isPendingBid;

@end

@implementation AdvistaNativeAdapter

static AdvistaNativeLoader *nativeLoader = nil;
static NSMutableSet *advista_pendingNativeAdapters;

+ (void)initialize {
    if (self == [AdvistaNativeAdapter class]) {
        advista_pendingNativeAdapters = [NSMutableSet set];
    }
}

- (void)dealloc {
    [advista_pendingNativeAdapters removeObject:self];
}

- (void)startBidWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
	NSString *unitId = info[@"slot_id"];
	nativeLoader = [[AdvistaNativeLoader alloc] init];
	nativeLoader.unitGroup = unitGroupModel;
	nativeLoader.placementID = placementModel.placementID;
	nativeLoader.unitID = unitId;
	nativeLoader.bidCompletion = completion;
	[nativeLoader beginBidAdWithInfo:info];
}

+ (void)bidRequestWithPlacementModel:(ATPlacementModel *)placementModel unitGroupModel:(ATUnitGroupModel *)unitGroupModel info:(NSDictionary *)info completion:(void(^)(ATBidInfo *bidInfo, NSError *error))completion {
	
	NSString *unitId = info[@"slot_id"];
	if (!unitId || unitId.length == 0) {
		if (completion) {
			completion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:0 userInfo:@{NSLocalizedDescriptionKey: @"Advista SDK unit ID is missing."}]);
		}
		return;
	}
	
	if ([AdvistaInitManager sharedManager].isInitSucceed) {
		[[[self alloc] init] startBidWithPlacementModel:placementModel unitGroupModel:unitGroupModel info:info completion:completion];
		return;
	}
	
	AdvistaNativeAdapter *adapter = [[AdvistaNativeAdapter alloc] init];
	adapter.isPendingBid = YES;
	adapter.pendingPlacementModel = placementModel;
	adapter.pendingUnitGroupModel = unitGroupModel;
	adapter.pendingServerInfo = info;
	adapter.pendingLocalInfo = info;
	adapter.pendingBidCompletion = [completion copy];
	[advista_pendingNativeAdapters addObject:adapter];
	[AdvistaInitManager initWithCustomInfo:info localInfo:info listener:adapter];
}

- (instancetype)initWithNetworkCustomInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {
	self = [super init];
	if (self) {
		if (![AdvistaInitManager sharedManager].isInitSucceed) {
			[AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
			[advista_pendingNativeAdapters addObject:self];
			_pendingServerInfo = serverInfo;
			_pendingLocalInfo = localInfo;
		}
	}
	return self;
}

- (void)startLoadWithServerInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo completion:(void (^)(NSArray *, NSError *))completion {
	NSString *unitId = serverInfo[@"slot_id"];
	self.loader = [[AdvistaNativeLoader alloc] init];
	self.loader.unitID = unitId;
	AdvistaAdapterNativeCustomEvent *customEvent = [[AdvistaAdapterNativeCustomEvent alloc] initWithInfo:serverInfo localInfo:localInfo];
	customEvent.requestCompletionBlock = completion;
	customEvent.loader = self.loader;
	self.loader.customEvent = customEvent;
	[self.loader beignLoadAdWithInfo:serverInfo localInfo:localInfo];
	_event = customEvent;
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
	[advista_pendingNativeAdapters addObject:self];
	[AdvistaInitManager initWithCustomInfo:serverInfo localInfo:localInfo listener:self];
}

+ (Class)rendererClass {
	return [AdvistaNativeRenderer class];
}

#pragma mark - AdvistaInitListener

- (void)onInitFailed:(NSInteger)code errorMsg:(nonnull NSString *)errorMsg {
	[AdvistaInitManager sharedManager].isInitSucceed = NO;
	if (_isPendingBid && _pendingBidCompletion) {
		_pendingBidCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
	} else if (_pendingLoadCompletion) {
		_pendingLoadCompletion(nil, [NSError errorWithDomain:@"com.jiaads.advista" code:code userInfo:@{NSLocalizedDescriptionKey: (errorMsg ?: @"Advista SDK init failed.")}]);
	}
	[advista_pendingNativeAdapters removeObject:self];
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
	[advista_pendingNativeAdapters removeObject:self];
	_pendingBidCompletion = nil;
	_pendingLoadCompletion = nil;
}

@end
