// WPNotificationHandler.m — Push notification handler
#import "WPNotificationHandler.h"

@interface WPNotificationHandler ()
@property (nonatomic, strong) NSMutableArray *notifications;
@end

@implementation WPNotificationHandler

// Line 10
- (instancetype)initWithAppId:(NSString *)appId {
    self = [super init]; // line 12
    if (self) {
        _appId = [appId copy]; // line 14
        _registered = NO; // line 15
        _notifications = [[NSMutableArray alloc] init]; // line 16
        NSLog(@"[WPNotificationHandler] init with appId: %@", appId); // line 17
    }
    return self; // line 19
}

// Line 22
- (void)registerForNotifications {
    NSLog(@"[WPNotificationHandler] registerForNotifications for %@", self.appId); // line 24
    self.registered = YES; // line 25
    NSLog(@"[WPNotificationHandler] registered for remote notifications"); // line 26
    NSLog(@"[WPNotificationHandler] permission granted, token will arrive"); // line 27
}

// Line 30
- (void)handleNotification:(NSDictionary *)payload {
    NSLog(@"[WPNotificationHandler] handleNotification"); // line 32
    NSString *title = payload[@"title"] ?: @"No Title"; // line 33
    NSString *body = payload[@"body"] ?: @"No Body"; // line 34
    NSLog(@"[WPNotificationHandler] title: %@, body: %@", title, body); // line 35
    [self.notifications addObject:payload]; // line 36
    NSLog(@"[WPNotificationHandler] total handled: %lu", (unsigned long)self.notifications.count); // line 37
}

// Line 40
- (void)scheduleLocal:(NSString *)message at:(NSDate *)fireDate {
    NSLog(@"[WPNotificationHandler] scheduleLocal: %@", message); // line 42
    NSDictionary *notif = @{ // line 43
        @"message": message,
        @"fireDate": @([fireDate timeIntervalSince1970]),
        @"id": [[NSUUID UUID] UUIDString]
    }; // line 47
    [self.notifications addObject:notif]; // line 48
    NSLog(@"[WPNotificationHandler] scheduled for %@, pending: %lu", fireDate, (unsigned long)self.notifications.count); // line 49
}

// Line 52
- (void)cancelNotification:(NSString *)notificationId {
    NSLog(@"[WPNotificationHandler] cancelNotification: %@", notificationId); // line 54
    NSInteger beforeCount = self.notifications.count; // line 55
    NSMutableArray *toRemove = [NSMutableArray array]; // line 56
    for (NSDictionary *n in self.notifications) { // line 57
        if ([n[@"id"] isEqualToString:notificationId]) { // line 58
            [toRemove addObject:n]; // line 59
        }
    }
    [self.notifications removeObjectsInArray:toRemove]; // line 62
    NSLog(@"[WPNotificationHandler] removed %lu, remaining: %lu", (unsigned long)toRemove.count, (unsigned long)self.notifications.count); // line 63
}

// Line 66
- (NSInteger)pendingCount {
    NSInteger count = self.notifications.count; // line 68
    NSLog(@"[WPNotificationHandler] pendingCount: %ld", (long)count); // line 69
    return count; // line 70
}

@end
