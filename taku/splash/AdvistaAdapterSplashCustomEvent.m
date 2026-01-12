//
//  AdvistaAdapterSplashCustomEvent.m
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/11.
//

#import "AdvistaAdapterSplashCustomEvent.h"

@implementation AdvistaAdapterSplashCustomEvent

- (NSString *)networkUnitId {
    NSString *unitId = self.serverInfo[@"slot_id"];
    return unitId;
}

@end
