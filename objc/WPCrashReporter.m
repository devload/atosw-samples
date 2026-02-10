// WPCrashReporter.m — Crash reporter implementation
#import "WPCrashReporter.h"

@interface WPCrashReporter ()
@property (nonatomic, strong) NSString *sessionId;
@property (nonatomic, strong) NSMutableArray<NSDictionary *> *crashEntries;
@end

@implementation WPCrashReporter

// Line 11
- (instancetype)init {
    self = [super init];                                 // line 12
    if (self) {
        _isInstalled = NO;                               // line 14
        _crashEntries = [NSMutableArray array];          // line 15
    }
    return self;                                         // line 17
}

// Line 20
- (void)installWithSessionId:(NSString *)sessionId {
    if (self.isInstalled) return;                         // line 21
    self.sessionId = sessionId;                          // line 22
    self.isInstalled = YES;                              // line 23
    NSLog(@"CrashReporter installed for session: %@", sessionId); // line 24
}

// Line 27
- (void)recordException:(NSException *)exception {
    NSDictionary *entry = @{                             // line 28
        @"name": exception.name ?: @"Unknown",           // line 29
        @"reason": exception.reason ?: @"No reason",     // line 30
        @"timestamp": @([[NSDate date] timeIntervalSince1970]), // line 31
        @"session": self.sessionId ?: @""                // line 32
    };
    [self.crashEntries addObject:entry];                 // line 34
    [self flushIfNeeded];                                // line 35
}

// Line 38
- (NSString *)symbolicateAddress:(uint64_t)address loadAddress:(uint64_t)loadAddress {
    uint64_t fileAddress = address - loadAddress;        // line 39
    return [NSString stringWithFormat:@"0x%llx", fileAddress]; // line 40
}

// Line 43
- (NSDictionary *)generateCrashReport {
    return @{                                            // line 44
        @"entries": [self.crashEntries copy],            // line 45
        @"session": self.sessionId ?: @"",               // line 46
        @"deviceModel": @"iPhone",                       // line 47
        @"osVersion": @"17.0"                            // line 48
    };
}

// Line 52
- (void)flushIfNeeded {
    if (self.crashEntries.count > 10) {                  // line 53
        NSArray *batch = [self.crashEntries subarrayWithRange:NSMakeRange(0, 10)]; // line 54
        [self.crashEntries removeObjectsInRange:NSMakeRange(0, 10)];              // line 55
        [self sendBatchToServer:batch];                   // line 56
    }
}

// Line 60
- (void)sendBatchToServer:(NSArray *)batch {
    NSData *json = [NSJSONSerialization dataWithJSONObject:batch // line 61
                                                  options:0     // line 62
                                                    error:nil]; // line 63
    NSLog(@"Sending %lu bytes crash data", (unsigned long)json.length); // line 64
}

@end
