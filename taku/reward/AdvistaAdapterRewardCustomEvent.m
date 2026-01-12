//
//  AdvistaAdapterRewardCustomEvent.m
//  jiaadsapp
//
//  Created by AI Assistant on 2025/1/27.
//

#import "AdvistaAdapterRewardCustomEvent.h"

@implementation AdvistaAdapterRewardCustomEvent

- (NSString *)networkUnitId {
    NSString *unitId = self.serverInfo[@"slot_id"];
    return unitId;
}

@end

