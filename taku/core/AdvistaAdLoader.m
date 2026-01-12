//
//  AdvistaAdLoader.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import "AdvistaAdLoader.h"
#import "advista/advista.h"

@implementation AdvistaAdLoader

- (void)beginBidAdWithInfo:(NSDictionary *)info {}

- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo {}

- (void)doHandleBidSuccess:(AdvistaTemplateAd *)ad {
    if (_bidCompletion) {
        ATBidInfo *bidInfo = [ATBidInfo bidInfoC2SWithPlacementID:self.placementID unitGroupUnitID:self.unitGroup.unitID adapterClassString:self.unitGroup.adapterClassString price:@(ad.getECPM).stringValue currencyType:ATBiddingCurrencyTypeCNYCents expirationInterval:self.unitGroup.networkTimeout customObject:ad];
        _bidCompletion(bidInfo, nil);
    }
}

- (void)doHandleBidError:(NSError *)error {
    if (_bidCompletion) {
        _bidCompletion(nil, error);
    }
}




@end
