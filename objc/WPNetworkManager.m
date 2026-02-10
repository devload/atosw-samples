// WPNetworkManager.m — Network manager implementation
#import "WPNetworkManager.h"

@interface WPNetworkManager ()
@property (nonatomic, strong) NSString *baseURL;
@property (nonatomic, assign) NSInteger timeout;
@end

@implementation WPNetworkManager

// Line 11
+ (instancetype)sharedInstance {
    static WPNetworkManager *instance = nil;             // line 12
    static dispatch_once_t onceToken;                    // line 13
    dispatch_once(&onceToken, ^{                         // line 14
        instance = [[WPNetworkManager alloc] init];      // line 15
    });
    return instance;                                     // line 17
}

// Line 20
- (void)configureWithBaseURL:(NSString *)baseURL timeout:(NSInteger)timeout {
    self.baseURL = baseURL;                              // line 21
    self.timeout = timeout;                              // line 22
    NSLog(@"Network configured: %@ (timeout=%ld)", baseURL, (long)timeout); // line 23
}

// Line 26
- (void)sendData:(NSData *)data toEndpoint:(NSString *)endpoint {
    NSString *url = [NSString stringWithFormat:@"%@/%@", self.baseURL, endpoint]; // line 27
    NSLog(@"POST %@ (%lu bytes)", url, (unsigned long)data.length);              // line 28
}

// Line 31
- (NSData *)fetchDataFromEndpoint:(NSString *)endpoint {
    NSString *url = [NSString stringWithFormat:@"%@/%@", self.baseURL, endpoint]; // line 32
    NSLog(@"GET %@", url);                               // line 33
    return [@"mock response" dataUsingEncoding:NSUTF8StringEncoding]; // line 34
}

@end
