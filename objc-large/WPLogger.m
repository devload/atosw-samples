// WPLogger.m — Logging utility (singleton)
#import "WPLogger.h"

@interface WPLogger ()
@property (nonatomic, assign) NSInteger messageCount;
@end

@implementation WPLogger

// Line 10
+ (instancetype)sharedLogger {
    static WPLogger *instance = nil; // line 12
    static dispatch_once_t onceToken; // line 13
    dispatch_once(&onceToken, ^{ // line 14
        instance = [[WPLogger alloc] init]; // line 15
        instance.logLevel = WPLogLevelDebug; // line 16
        instance.messageCount = 0; // line 17
        NSLog(@"[WPLogger] singleton created"); // line 18
    }); // line 19
    return instance; // line 20
}

// Line 23
- (void)logDebug:(NSString *)message {
    if (self.logLevel <= WPLogLevelDebug) { // line 25
        self.messageCount++; // line 26
        NSString *formatted = [NSString stringWithFormat:@"[DEBUG #%ld] %@", (long)self.messageCount, message]; // line 27
        NSLog(@"%@", formatted); // line 28
    }
}

// Line 32
- (void)logInfo:(NSString *)message {
    if (self.logLevel <= WPLogLevelInfo) { // line 34
        self.messageCount++; // line 35
        NSString *formatted = [NSString stringWithFormat:@"[INFO #%ld] %@", (long)self.messageCount, message]; // line 36
        NSLog(@"%@", formatted); // line 37
    }
}

// Line 41
- (void)logWarning:(NSString *)message {
    if (self.logLevel <= WPLogLevelWarning) { // line 43
        self.messageCount++; // line 44
        NSString *formatted = [NSString stringWithFormat:@"[WARN #%ld] %@", (long)self.messageCount, message]; // line 45
        NSLog(@"%@", formatted); // line 46
    }
}

// Line 50
- (void)logError:(NSString *)message {
    self.messageCount++; // line 52
    NSString *formatted = [NSString stringWithFormat:@"[ERROR #%ld] %@", (long)self.messageCount, message]; // line 53
    NSLog(@"%@", formatted); // line 54
    NSLog(@"[WPLogger] error logged, total messages: %ld", (long)self.messageCount); // line 55
}

// Line 58
- (void)setLogLevel:(WPLogLevel)level {
    NSString *levelNames[] = {@"DEBUG", @"INFO", @"WARNING", @"ERROR"}; // line 60
    NSLog(@"[WPLogger] setLogLevel: %@", levelNames[level]); // line 61
    _logLevel = level; // line 62
    NSLog(@"[WPLogger] log level changed to %ld", (long)level); // line 63
}

@end
