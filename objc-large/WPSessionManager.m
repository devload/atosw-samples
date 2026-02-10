// WPSessionManager.m — Session lifecycle manager (singleton)
#import "WPSessionManager.h"

@interface WPSessionManager ()
@property (nonatomic, strong) NSString *sessionId;
@property (nonatomic, assign) BOOL active;
@property (nonatomic, strong) NSDate *startTime;
@property (nonatomic, strong) NSMutableDictionary *sessionData;
@property (nonatomic, strong) NSString *token;
@end

@implementation WPSessionManager

// Line 15
+ (instancetype)sharedInstance {
    static WPSessionManager *instance = nil; // line 17
    static dispatch_once_t onceToken; // line 18
    dispatch_once(&onceToken, ^{ // line 19
        instance = [[WPSessionManager alloc] init]; // line 20
        instance.sessionData = [[NSMutableDictionary alloc] init]; // line 21
        instance.active = NO; // line 22
        NSLog(@"[WPSessionManager] singleton created"); // line 23
    }); // line 24
    return instance; // line 25
}

// Line 28
- (void)startSession {
    NSLog(@"[WPSessionManager] startSession"); // line 30
    self.sessionId = [[NSUUID UUID] UUIDString]; // line 31
    self.startTime = [NSDate date]; // line 32
    self.active = YES; // line 33
    self.token = [NSString stringWithFormat:@"tok_%@", [self.sessionId substringToIndex:8]]; // line 34
    NSLog(@"[WPSessionManager] session started: %@", self.sessionId); // line 35
}

// Line 38
- (void)endSession {
    NSLog(@"[WPSessionManager] endSession: %@", self.sessionId); // line 40
    NSTimeInterval duration = [[NSDate date] timeIntervalSinceDate:self.startTime]; // line 41
    NSLog(@"[WPSessionManager] session lasted %.2f seconds", duration); // line 42
    self.active = NO; // line 43
    self.sessionId = nil; // line 44
    self.token = nil; // line 45
}

// Line 48
- (NSString *)currentSessionId {
    NSLog(@"[WPSessionManager] currentSessionId: %@", self.sessionId); // line 50
    return self.sessionId; // line 51
}

// Line 54
- (NSTimeInterval)sessionDuration {
    if (!self.startTime) { // line 56
        NSLog(@"[WPSessionManager] no active session"); // line 57
        return 0.0; // line 58
    }
    NSTimeInterval duration = [[NSDate date] timeIntervalSinceDate:self.startTime]; // line 60
    NSLog(@"[WPSessionManager] duration: %.2f seconds", duration); // line 61
    return duration; // line 62
}

// Line 65
- (BOOL)isActive {
    NSLog(@"[WPSessionManager] isActive: %d", self.active); // line 67
    return self.active; // line 68
}

// Line 71
- (void)refreshToken {
    NSLog(@"[WPSessionManager] refreshToken"); // line 73
    NSString *oldToken = self.token; // line 74
    self.token = [NSString stringWithFormat:@"tok_%ld", (long)[[NSDate date] timeIntervalSince1970]]; // line 75
    NSLog(@"[WPSessionManager] token refreshed from %@ to %@", oldToken, self.token); // line 76
}

// Line 79
- (BOOL)validateSession {
    BOOL hasId = self.sessionId != nil; // line 81
    BOOL hasToken = self.token != nil; // line 82
    BOOL valid = hasId && hasToken && self.active; // line 83
    NSLog(@"[WPSessionManager] validateSession: %d (id=%d, token=%d, active=%d)", valid, hasId, hasToken, self.active); // line 84
    return valid; // line 85
}

// Line 88
- (void)saveSessionData:(NSDictionary *)data {
    NSLog(@"[WPSessionManager] saveSessionData with %lu keys", (unsigned long)data.count); // line 90
    [self.sessionData addEntriesFromDictionary:data]; // line 91
    NSLog(@"[WPSessionManager] total stored keys: %lu", (unsigned long)self.sessionData.count); // line 92
}

// Line 95
- (NSDictionary *)loadSessionData {
    NSLog(@"[WPSessionManager] loadSessionData"); // line 97
    NSDictionary *copy = [self.sessionData copy]; // line 98
    NSLog(@"[WPSessionManager] returning %lu session data entries", (unsigned long)copy.count); // line 99
    return copy; // line 100
}

@end
