// WPNetworkClient.h — HTTP network client
#import <Foundation/Foundation.h>

typedef void (^WPNetworkCompletion)(NSDictionary *response, NSError *error);

@interface WPNetworkClient : NSObject

@property (nonatomic, strong) NSString *baseURL;
@property (nonatomic, strong) NSString *authToken;
@property (nonatomic, assign) NSInteger activeRequests;

- (instancetype)initWithBaseURL:(NSString *)baseURL;
- (void)GET:(NSString *)endpoint parameters:(NSDictionary *)params completion:(WPNetworkCompletion)completion;
- (void)POST:(NSString *)endpoint body:(NSDictionary *)body completion:(WPNetworkCompletion)completion;
- (void)PUT:(NSString *)endpoint body:(NSDictionary *)body completion:(WPNetworkCompletion)completion;
- (void)DELETE:(NSString *)endpoint completion:(WPNetworkCompletion)completion;
- (void)uploadData:(NSData *)data toPath:(NSString *)path;
- (void)downloadFromPath:(NSString *)path;
- (void)setAuthToken:(NSString *)token;
- (void)retryRequest:(NSString *)endpoint maxRetries:(NSInteger)maxRetries;
- (void)cancelAllRequests;
- (NSString *)buildURLForEndpoint:(NSString *)endpoint;
- (NSDictionary *)parseResponse:(NSData *)data;

@end
