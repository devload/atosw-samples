// WPAnalytics.h — Analytics event tracking
#import <Foundation/Foundation.h>

@interface WPAnalytics : NSObject

@property (nonatomic, strong) NSString *apiKey;
@property (nonatomic, strong) NSString *userId;
@property (nonatomic, assign) BOOL optedOut;

- (instancetype)initWithApiKey:(NSString *)apiKey;
- (void)trackEvent:(NSString *)event;
- (void)trackEvent:(NSString *)event properties:(NSDictionary *)properties;
- (void)trackScreen:(NSString *)screenName;
- (void)setUserId:(NSString *)userId;
- (void)flush;
- (void)optOut;
- (NSInteger)eventCount;

@end
