// WPAPIRouter.h — API endpoint router
#import <Foundation/Foundation.h>

@interface WPAPIRouter : NSObject

@property (nonatomic, strong) NSString *apiVersion;
@property (nonatomic, strong) NSString *baseURL;

- (instancetype)initWithVersion:(NSString *)version;
- (NSString *)usersEndpoint;
- (NSString *)sessionsEndpoint;
- (NSString *)crashesEndpoint;
- (NSString *)analyticsEndpoint;
- (NSString *)buildURL:(NSString *)endpoint withParams:(NSDictionary *)params;
- (NSString *)addQueryParam:(NSString *)key value:(NSString *)value toURL:(NSString *)url;
- (NSString *)fullURLForEndpoint:(NSString *)endpoint;

@end
