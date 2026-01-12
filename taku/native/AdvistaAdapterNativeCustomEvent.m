//
//  AdvistaAdapterNativeCustomEvent.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/13.
//

#import "AdvistaAdapterNativeCustomEvent.h"

@implementation AdvistaAdapterNativeCustomEvent

- (NSString *)networkUnitId {
    NSString *unitId = self.serverInfo[@"slot_id"];
    return unitId;
}

@end
