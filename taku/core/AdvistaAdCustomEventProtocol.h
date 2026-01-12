//
//  AdvistaAdCustomEventProtocol.h
//  advista
//
//  Created by 苹果 on 2025/10/16.
//

#ifndef AdvistaAdCustomEventProtocol_h
#define AdvistaAdCustomEventProtocol_h

@protocol AdvistaAdCustomEventProtocol <NSObject>

- (void)beginBidAdWithInfo:(NSDictionary*)info;
- (void)beignLoadAdWithInfo:(NSDictionary *)serverInfo localInfo:(NSDictionary *)localInfo;

@end


#endif /* AdvistaAdCustomEventProtocol_h */
