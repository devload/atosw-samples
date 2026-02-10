// WPNetworkManager.h — Network manager
#import <Foundation/Foundation.h>

@interface WPNetworkManager : NSObject
+ (instancetype)sharedInstance;
- (void)configureWithBaseURL:(NSString *)baseURL timeout:(NSInteger)timeout;
- (void)sendData:(NSData *)data toEndpoint:(NSString *)endpoint;
- (NSData *)fetchDataFromEndpoint:(NSString *)endpoint;
@end
