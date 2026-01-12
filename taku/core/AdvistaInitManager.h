//
//  AdvistaInitManager.h
//  jiaadsapp
//
//  Created by 苹果 on 2025/10/16.
//

#import <Foundation/Foundation.h>
#import "advista/advista.h"

NS_ASSUME_NONNULL_BEGIN

@interface AdvistaInitManager : NSObject

@property (atomic, assign) BOOL isInitSucceed;

+ (instancetype)sharedManager;

+ (void)initWithCustomInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo;

/**
 使用外部 listener 进行 Advista SDK 初始化（仅首次生效）
 */
+ (void)initWithCustomInfo:(NSDictionary *)serverInfo
                 localInfo:(NSDictionary *)localInfo
                  listener:(id<AdvistaInitListener>)listener;

@end

NS_ASSUME_NONNULL_END
