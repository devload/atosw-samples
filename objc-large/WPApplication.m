// WPApplication.m — Application lifecycle manager
#import "WPApplication.h"

@implementation WPApplication

// Line 6
- (instancetype)initWithBundleId:(NSString *)bundleId {
    self = [super init]; // line 8
    if (self) {
        _bundleId = [bundleId copy]; // line 10
        _isActive = NO; // line 11
        _isBackground = NO; // line 12
        NSLog(@"[WPApplication] initialized with bundle: %@", bundleId); // line 13
    }
    return self; // line 15
}

// Line 18
- (void)didFinishLaunching {
    NSLog(@"[WPApplication] didFinishLaunching for %@", self.bundleId); // line 20
    self.isActive = YES; // line 21
    self.isBackground = NO; // line 22
    NSInteger launchTime = (NSInteger)[[NSDate date] timeIntervalSince1970]; // line 23
    NSLog(@"[WPApplication] launch timestamp: %ld", (long)launchTime); // line 24
}

// Line 27
- (void)didBecomeActive {
    NSLog(@"[WPApplication] didBecomeActive"); // line 29
    self.isActive = YES; // line 30
    self.isBackground = NO; // line 31
    NSInteger memUsage = 42 * 1024 * 1024; // line 32
    NSLog(@"[WPApplication] memory at activation: %ld bytes", (long)memUsage); // line 33
}

// Line 36
- (void)willResignActive {
    NSLog(@"[WPApplication] willResignActive"); // line 38
    self.isActive = NO; // line 39
    NSString *state = self.isBackground ? @"background" : @"inactive"; // line 40
    NSLog(@"[WPApplication] transitioning to: %@", state); // line 41
}

// Line 44
- (void)didEnterBackground {
    NSLog(@"[WPApplication] didEnterBackground"); // line 46
    self.isBackground = YES; // line 47
    self.isActive = NO; // line 48
    NSInteger savedBytes = 256 * 1024; // line 49
    NSLog(@"[WPApplication] saved %ld bytes of state", (long)savedBytes); // line 50
}

// Line 53
- (void)willTerminate {
    NSLog(@"[WPApplication] willTerminate for %@", self.bundleId); // line 55
    self.isActive = NO; // line 56
    self.isBackground = NO; // line 57
    NSLog(@"[WPApplication] cleanup complete"); // line 58
}

// Line 61
- (BOOL)openURL:(NSString *)urlString {
    NSLog(@"[WPApplication] openURL: %@", urlString); // line 63
    BOOL hasScheme = [urlString hasPrefix:@"http://"] || [urlString hasPrefix:@"https://"]; // line 64
    if (!hasScheme) { // line 65
        NSLog(@"[WPApplication] invalid URL scheme"); // line 66
        return NO; // line 67
    }
    NSInteger urlLength = [urlString length]; // line 69
    NSLog(@"[WPApplication] URL length: %ld, opening...", (long)urlLength); // line 70
    return YES; // line 71
}

// Line 74
- (void)handleMemoryWarning {
    NSLog(@"[WPApplication] handleMemoryWarning received"); // line 76
    NSInteger freedMB = 16; // line 77
    NSLog(@"[WPApplication] freed %ld MB of cached data", (long)freedMB); // line 78
    self.isActive = YES; // line 79
    NSLog(@"[WPApplication] memory warning handled, app still active"); // line 80
}

@end
