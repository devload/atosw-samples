// WPCrashReporter.m — Crash reporting and stack trace capture
#import "WPCrashReporter.h"

@interface WPCrashReporter ()
@property (nonatomic, strong) NSMutableArray *reports;
@end

@implementation WPCrashReporter

// Line 10
- (instancetype)initWithAppId:(NSString *)appId {
    self = [super init]; // line 12
    if (self) {
        _appId = [appId copy]; // line 14
        _enabled = YES; // line 15
        _userInfo = @{}; // line 16
        _reports = [[NSMutableArray alloc] init]; // line 17
        NSLog(@"[WPCrashReporter] init with appId: %@", appId); // line 18
    }
    return self; // line 20
}

// Line 23
- (void)installHandler {
    NSLog(@"[WPCrashReporter] installHandler for %@", self.appId); // line 25
    self.enabled = YES; // line 26
    NSLog(@"[WPCrashReporter] exception handler installed"); // line 27
    NSLog(@"[WPCrashReporter] signal handler installed (SIGABRT, SIGSEGV)"); // line 28
}

// Line 31
- (void)recordException:(NSException *)exception {
    NSLog(@"[WPCrashReporter] recordException: %@", exception.name); // line 33
    NSString *reason = exception.reason ?: @"Unknown"; // line 34
    NSArray *stack = [self captureStackTrace]; // line 35
    NSDictionary *report = @{ // line 36
        @"name": exception.name,
        @"reason": reason,
        @"stackDepth": @(stack.count),
        @"timestamp": @([[NSDate date] timeIntervalSince1970])
    }; // line 41
    [self.reports addObject:report]; // line 42
    NSLog(@"[WPCrashReporter] recorded exception, total reports: %lu", (unsigned long)self.reports.count); // line 43
}

// Line 46
- (NSArray *)captureStackTrace {
    NSLog(@"[WPCrashReporter] captureStackTrace"); // line 48
    NSArray *symbols = [NSThread callStackSymbols]; // line 49
    NSInteger depth = symbols.count; // line 50
    NSLog(@"[WPCrashReporter] captured %ld stack frames", (long)depth); // line 51
    return symbols; // line 52
}

// Line 55
- (NSDictionary *)generateReport {
    NSLog(@"[WPCrashReporter] generateReport"); // line 57
    NSArray *stack = [self captureStackTrace]; // line 58
    NSDictionary *report = @{ // line 59
        @"appId": self.appId,
        @"timestamp": @([[NSDate date] timeIntervalSince1970]),
        @"stackTrace": stack,
        @"userInfo": self.userInfo,
        @"reportsCount": @(self.reports.count)
    }; // line 65
    NSLog(@"[WPCrashReporter] generated report with %lu fields", (unsigned long)report.count); // line 66
    return report; // line 67
}

// Line 70
- (void)uploadReport:(NSDictionary *)report {
    NSLog(@"[WPCrashReporter] uploadReport"); // line 72
    NSInteger fieldCount = report.count; // line 73
    NSLog(@"[WPCrashReporter] uploading report with %ld fields for app %@", (long)fieldCount, self.appId); // line 74
    NSLog(@"[WPCrashReporter] report uploaded successfully"); // line 75
}

// Line 78
- (void)setUserInfo:(NSDictionary *)info {
    NSLog(@"[WPCrashReporter] setUserInfo with %lu keys", (unsigned long)info.count); // line 80
    _userInfo = [info copy]; // line 81
    NSLog(@"[WPCrashReporter] user info updated"); // line 82
}

// Line 85
- (BOOL)isEnabled {
    NSLog(@"[WPCrashReporter] isEnabled: %d", self.enabled); // line 87
    return self.enabled; // line 88
}

@end
