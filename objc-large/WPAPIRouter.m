// WPAPIRouter.m — API endpoint router
#import "WPAPIRouter.h"

@implementation WPAPIRouter

// Line 6
- (instancetype)initWithVersion:(NSString *)version {
    self = [super init]; // line 8
    if (self) {
        _apiVersion = [version copy]; // line 10
        _baseURL = [NSString stringWithFormat:@"https://api.whatap.io/%@", version]; // line 11
        NSLog(@"[WPAPIRouter] init with version: %@", version); // line 12
    }
    return self; // line 14
}

// Line 17
- (NSString *)usersEndpoint {
    NSString *ep = [NSString stringWithFormat:@"%@/users", self.baseURL]; // line 19
    NSLog(@"[WPAPIRouter] usersEndpoint: %@", ep); // line 20
    return ep; // line 21
}

// Line 24
- (NSString *)sessionsEndpoint {
    NSString *ep = [NSString stringWithFormat:@"%@/sessions", self.baseURL]; // line 26
    NSLog(@"[WPAPIRouter] sessionsEndpoint: %@", ep); // line 27
    return ep; // line 28
}

// Line 31
- (NSString *)crashesEndpoint {
    NSString *ep = [NSString stringWithFormat:@"%@/crashes", self.baseURL]; // line 33
    NSLog(@"[WPAPIRouter] crashesEndpoint: %@", ep); // line 34
    return ep; // line 35
}

// Line 38
- (NSString *)analyticsEndpoint {
    NSString *ep = [NSString stringWithFormat:@"%@/analytics", self.baseURL]; // line 40
    NSLog(@"[WPAPIRouter] analyticsEndpoint: %@", ep); // line 41
    return ep; // line 42
}

// Line 45
- (NSString *)buildURL:(NSString *)endpoint withParams:(NSDictionary *)params {
    NSLog(@"[WPAPIRouter] buildURL: %@ with %lu params", endpoint, (unsigned long)params.count); // line 47
    NSMutableString *url = [NSMutableString stringWithFormat:@"%@/%@", self.baseURL, endpoint]; // line 48
    if (params.count > 0) { // line 49
        [url appendString:@"?"]; // line 50
        NSInteger i = 0; // line 51
        for (NSString *key in params) { // line 52
            if (i > 0) [url appendString:@"&"]; // line 53
            [url appendFormat:@"%@=%@", key, params[key]]; // line 54
            i++; // line 55
        }
    }
    NSLog(@"[WPAPIRouter] built URL: %@", url); // line 58
    return [url copy]; // line 59
}

// Line 62
- (NSString *)addQueryParam:(NSString *)key value:(NSString *)value toURL:(NSString *)url {
    NSLog(@"[WPAPIRouter] addQueryParam %@=%@ to %@", key, value, url); // line 64
    NSString *separator = [url containsString:@"?"] ? @"&" : @"?"; // line 65
    NSString *result = [NSString stringWithFormat:@"%@%@%@=%@", url, separator, key, value]; // line 66
    NSLog(@"[WPAPIRouter] result URL: %@", result); // line 67
    return result; // line 68
}

// Line 71
- (NSString *)fullURLForEndpoint:(NSString *)endpoint {
    NSString *full = [NSString stringWithFormat:@"%@/%@", self.baseURL, endpoint]; // line 73
    NSInteger len = full.length; // line 74
    NSLog(@"[WPAPIRouter] fullURL: %@ (length: %ld)", full, (long)len); // line 75
    return full; // line 76
}

@end
