// WPCrashReporter.h — Crash reporting and stack trace capture
#import <Foundation/Foundation.h>

@interface WPCrashReporter : NSObject

@property (nonatomic, strong) NSString *appId;
@property (nonatomic, assign) BOOL enabled;
@property (nonatomic, strong) NSDictionary *userInfo;

- (instancetype)initWithAppId:(NSString *)appId;
- (void)installHandler;
- (void)recordException:(NSException *)exception;
- (NSArray *)captureStackTrace;
- (NSDictionary *)generateReport;
- (void)uploadReport:(NSDictionary *)report;
- (void)setUserInfo:(NSDictionary *)info;
- (BOOL)isEnabled;

@end
