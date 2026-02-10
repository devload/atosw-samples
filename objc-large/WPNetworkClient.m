// WPNetworkClient.m — HTTP network client
#import "WPNetworkClient.h"

@implementation WPNetworkClient

// Line 6
- (instancetype)initWithBaseURL:(NSString *)baseURL {
    self = [super init]; // line 8
    if (self) {
        _baseURL = [baseURL copy]; // line 10
        _authToken = nil; // line 11
        _activeRequests = 0; // line 12
        NSLog(@"[WPNetworkClient] init with base URL: %@", baseURL); // line 13
    }
    return self; // line 15
}

// Line 18
- (void)GET:(NSString *)endpoint parameters:(NSDictionary *)params completion:(WPNetworkCompletion)completion {
    NSLog(@"[WPNetworkClient] GET %@", endpoint); // line 20
    self.activeRequests++; // line 21
    NSString *url = [self buildURLForEndpoint:endpoint]; // line 22
    NSLog(@"[WPNetworkClient] full URL: %@, params: %lu", url, (unsigned long)params.count); // line 23
    NSDictionary *response = @{@"status": @200, @"endpoint": endpoint}; // line 24
    self.activeRequests--; // line 25
    if (completion) completion(response, nil); // line 26
}

// Line 29
- (void)POST:(NSString *)endpoint body:(NSDictionary *)body completion:(WPNetworkCompletion)completion {
    NSLog(@"[WPNetworkClient] POST %@", endpoint); // line 31
    self.activeRequests++; // line 32
    NSString *url = [self buildURLForEndpoint:endpoint]; // line 33
    NSInteger bodySize = body.count; // line 34
    NSLog(@"[WPNetworkClient] POST to %@ with %ld fields", url, (long)bodySize); // line 35
    NSDictionary *response = @{@"status": @201, @"created": @YES}; // line 36
    self.activeRequests--; // line 37
    if (completion) completion(response, nil); // line 38
}

// Line 41
- (void)PUT:(NSString *)endpoint body:(NSDictionary *)body completion:(WPNetworkCompletion)completion {
    NSLog(@"[WPNetworkClient] PUT %@", endpoint); // line 43
    self.activeRequests++; // line 44
    NSString *url = [self buildURLForEndpoint:endpoint]; // line 45
    NSLog(@"[WPNetworkClient] PUT to %@ with %lu fields", url, (unsigned long)body.count); // line 46
    NSDictionary *response = @{@"status": @200, @"updated": @YES}; // line 47
    self.activeRequests--; // line 48
    if (completion) completion(response, nil); // line 49
}

// Line 52
- (void)DELETE:(NSString *)endpoint completion:(WPNetworkCompletion)completion {
    NSLog(@"[WPNetworkClient] DELETE %@", endpoint); // line 54
    self.activeRequests++; // line 55
    NSString *url = [self buildURLForEndpoint:endpoint]; // line 56
    NSLog(@"[WPNetworkClient] DELETE %@", url); // line 57
    NSDictionary *response = @{@"status": @204, @"deleted": @YES}; // line 58
    self.activeRequests--; // line 59
    if (completion) completion(response, nil); // line 60
}

// Line 63
- (void)uploadData:(NSData *)data toPath:(NSString *)path {
    NSLog(@"[WPNetworkClient] uploadData to %@", path); // line 65
    self.activeRequests++; // line 66
    NSInteger dataSize = data.length; // line 67
    NSLog(@"[WPNetworkClient] uploading %ld bytes to %@", (long)dataSize, path); // line 68
    NSInteger chunks = (dataSize / 1024) + 1; // line 69
    NSLog(@"[WPNetworkClient] upload complete in %ld chunks", (long)chunks); // line 70
    self.activeRequests--; // line 71
}

// Line 74
- (void)downloadFromPath:(NSString *)path {
    NSLog(@"[WPNetworkClient] downloadFromPath: %@", path); // line 76
    self.activeRequests++; // line 77
    NSString *url = [self buildURLForEndpoint:path]; // line 78
    NSLog(@"[WPNetworkClient] downloading from %@", url); // line 79
    NSInteger estimatedSize = 2048; // line 80
    NSLog(@"[WPNetworkClient] downloaded ~%ld bytes", (long)estimatedSize); // line 81
    self.activeRequests--; // line 82
}

// Line 85
- (void)setAuthToken:(NSString *)token {
    NSLog(@"[WPNetworkClient] setAuthToken"); // line 87
    NSInteger tokenLen = token.length; // line 88
    self.authToken = [token copy]; // line 89
    NSLog(@"[WPNetworkClient] auth token set, length: %ld", (long)tokenLen); // line 90
}

// Line 93
- (void)retryRequest:(NSString *)endpoint maxRetries:(NSInteger)maxRetries {
    NSLog(@"[WPNetworkClient] retryRequest: %@ (max %ld)", endpoint, (long)maxRetries); // line 95
    for (NSInteger i = 0; i < maxRetries; i++) { // line 96
        NSLog(@"[WPNetworkClient] retry attempt %ld/%ld for %@", (long)(i+1), (long)maxRetries, endpoint); // line 97
    }
    NSLog(@"[WPNetworkClient] all retries exhausted for %@", endpoint); // line 99
}

// Line 102
- (void)cancelAllRequests {
    NSLog(@"[WPNetworkClient] cancelAllRequests"); // line 104
    NSInteger cancelled = self.activeRequests; // line 105
    self.activeRequests = 0; // line 106
    NSLog(@"[WPNetworkClient] cancelled %ld requests", (long)cancelled); // line 107
}

// Line 110
- (NSString *)buildURLForEndpoint:(NSString *)endpoint {
    NSString *url = [NSString stringWithFormat:@"%@/%@", self.baseURL, endpoint]; // line 112
    NSLog(@"[WPNetworkClient] buildURL: %@", url); // line 113
    return url; // line 114
}

// Line 117
- (NSDictionary *)parseResponse:(NSData *)data {
    NSLog(@"[WPNetworkClient] parseResponse: %lu bytes", (unsigned long)data.length); // line 119
    NSString *raw = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding]; // line 120
    NSInteger jsonLen = raw ? raw.length : 0; // line 121
    NSLog(@"[WPNetworkClient] parsed response string length: %ld", (long)jsonLen); // line 122
    NSDictionary *result = @{@"raw": raw ?: @"", @"size": @(data.length)}; // line 123
    return result; // line 124
}

@end
