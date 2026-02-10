// WPAnalytics.m — Analytics event tracking
#import "WPAnalytics.h"

@interface WPAnalytics ()
@property (nonatomic, strong) NSMutableArray *events;
@end

@implementation WPAnalytics

// Line 10
- (instancetype)initWithApiKey:(NSString *)apiKey {
    self = [super init]; // line 12
    if (self) {
        _apiKey = [apiKey copy]; // line 14
        _userId = nil; // line 15
        _optedOut = NO; // line 16
        _events = [[NSMutableArray alloc] init]; // line 17
        NSLog(@"[WPAnalytics] init with apiKey: %@", apiKey); // line 18
    }
    return self; // line 20
}

// Line 23
- (void)trackEvent:(NSString *)event {
    NSLog(@"[WPAnalytics] trackEvent: %@", event); // line 25
    if (self.optedOut) { // line 26
        NSLog(@"[WPAnalytics] user opted out, skipping"); // line 27
        return; // line 28
    }
    NSDictionary *entry = @{@"event": event, @"timestamp": @([[NSDate date] timeIntervalSince1970])}; // line 30
    [self.events addObject:entry]; // line 31
    NSLog(@"[WPAnalytics] tracked, total events: %lu", (unsigned long)self.events.count); // line 32
}

// Line 35
- (void)trackEvent:(NSString *)event properties:(NSDictionary *)properties {
    NSLog(@"[WPAnalytics] trackEvent: %@ with %lu properties", event, (unsigned long)properties.count); // line 37
    if (self.optedOut) { // line 38
        NSLog(@"[WPAnalytics] user opted out, skipping"); // line 39
        return; // line 40
    }
    NSMutableDictionary *entry = [NSMutableDictionary dictionary]; // line 42
    entry[@"event"] = event; // line 43
    entry[@"timestamp"] = @([[NSDate date] timeIntervalSince1970]); // line 44
    entry[@"properties"] = properties; // line 45
    [self.events addObject:entry]; // line 46
    NSLog(@"[WPAnalytics] tracked with properties, total: %lu", (unsigned long)self.events.count); // line 47
}

// Line 50
- (void)trackScreen:(NSString *)screenName {
    NSLog(@"[WPAnalytics] trackScreen: %@", screenName); // line 52
    NSDictionary *entry = @{ // line 53
        @"event": @"screen_view",
        @"screen": screenName,
        @"timestamp": @([[NSDate date] timeIntervalSince1970])
    }; // line 57
    [self.events addObject:entry]; // line 58
    NSLog(@"[WPAnalytics] screen tracked: %@", screenName); // line 59
}

// Line 62
- (void)setUserId:(NSString *)userId {
    NSLog(@"[WPAnalytics] setUserId: %@", userId); // line 64
    _userId = [userId copy]; // line 65
    NSLog(@"[WPAnalytics] userId set, events count: %lu", (unsigned long)self.events.count); // line 66
}

// Line 69
- (void)flush {
    NSLog(@"[WPAnalytics] flush"); // line 71
    NSInteger count = self.events.count; // line 72
    NSLog(@"[WPAnalytics] flushing %ld events to server", (long)count); // line 73
    [self.events removeAllObjects]; // line 74
    NSLog(@"[WPAnalytics] flush complete, queue empty"); // line 75
}

// Line 78
- (void)optOut {
    NSLog(@"[WPAnalytics] optOut"); // line 80
    self.optedOut = YES; // line 81
    [self.events removeAllObjects]; // line 82
    NSLog(@"[WPAnalytics] user opted out, events cleared"); // line 83
}

// Line 86
- (NSInteger)eventCount {
    NSInteger count = self.events.count; // line 88
    NSLog(@"[WPAnalytics] eventCount: %ld", (long)count); // line 89
    return count; // line 90
}

@end
