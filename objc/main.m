// main.m — Entry point for Objective-C test app
#import <Foundation/Foundation.h>
#import "WPAppDelegate.h"
#import "WPCrashReporter.h"
#import "WPNetworkManager.h"

// Line 7
int main(int argc, const char * argv[]) {
    @autoreleasepool {
        WPAppDelegate *delegate = [[WPAppDelegate alloc] init]; // line 9
        [delegate applicationDidFinishLaunching];                // line 10

        WPCrashReporter *reporter = [[WPCrashReporter alloc] init]; // line 12
        [reporter installWithSessionId:@"test-session"];            // line 13

        NSException *testException = [NSException             // line 15
            exceptionWithName:@"TestCrash"                    // line 16
            reason:@"Testing crash report"                    // line 17
            userInfo:nil];                                    // line 18
        [reporter recordException:testException];             // line 19

        NSString *sym = [reporter symbolicateAddress:0x104003A7C  // line 21
                                        loadAddress:0x104000000]; // line 22
        NSLog(@"Symbolicated: %@", sym);                      // line 23

        NSDictionary *report = [reporter generateCrashReport]; // line 25
        NSLog(@"Report: %@", report);                          // line 26

        WPNetworkManager *net = [WPNetworkManager sharedInstance]; // line 28
        [net sendData:[@"crash" dataUsingEncoding:NSUTF8StringEncoding] // line 29
           toEndpoint:@"crashes"];                              // line 30

        NSData *response = [net fetchDataFromEndpoint:@"config"]; // line 32
        NSLog(@"Response: %lu bytes", (unsigned long)response.length); // line 33

        [delegate applicationDidEnterBackground];              // line 35
    }
    return 0;                                                  // line 37
}
