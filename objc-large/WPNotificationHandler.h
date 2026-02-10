// WPNotificationHandler.h — Push notification handler
#import <Foundation/Foundation.h>

@interface WPNotificationHandler : NSObject

@property (nonatomic, strong) NSString *appId;
@property (nonatomic, assign) BOOL registered;

- (instancetype)initWithAppId:(NSString *)appId;
- (void)registerForNotifications;
- (void)handleNotification:(NSDictionary *)payload;
- (void)scheduleLocal:(NSString *)message at:(NSDate *)fireDate;
- (void)cancelNotification:(NSString *)notificationId;
- (NSInteger)pendingCount;

@end
