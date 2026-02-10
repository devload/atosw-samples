// WPAppDelegate.m — iOS App Delegate implementation
#import "WPAppDelegate.h"
#import "WPCrashReporter.h"
#import "WPNetworkManager.h"

@implementation WPAppDelegate

// Line 8
- (BOOL)applicationDidFinishLaunching {
    self.sessionId = [[NSUUID UUID] UUIDString];      // line 9
    NSLog(@"App launched: %@", self.sessionId);        // line 10
    [self setupCrashReporting];                        // line 11
    [self initializeNetworking];                       // line 12
    return YES;                                        // line 13
}

// Line 16
- (void)applicationDidEnterBackground {
    [self savePendingData];                            // line 17
    NSLog(@"Entered background");                      // line 18
}

// Line 21
- (void)setupCrashReporting {
    WPCrashReporter *reporter = [[WPCrashReporter alloc] init]; // line 22
    [reporter installWithSessionId:self.sessionId];    // line 23
    NSLog(@"Crash reporting configured");              // line 24
}

// Line 27
- (void)initializeNetworking {
    WPNetworkManager *manager = [WPNetworkManager sharedInstance]; // line 28
    [manager configureWithBaseURL:@"https://api.whatap.io"       // line 29
                          timeout:30];                            // line 30
    NSLog(@"Networking initialized");                  // line 31
}

// Line 34
- (void)savePendingData {
    NSDictionary *data = @{                            // line 35
        @"session": self.sessionId ?: @"",             // line 36
        @"timestamp": @([[NSDate date] timeIntervalSince1970]) // line 37
    };
    NSData *json = [NSJSONSerialization dataWithJSONObject:data // line 39
                                                  options:0    // line 40
                                                    error:nil]; // line 41
    NSLog(@"Saved %lu bytes", (unsigned long)json.length);      // line 42
}

@end
