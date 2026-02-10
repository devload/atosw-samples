// WPCrashReporter.h — Crash reporter
#import <Foundation/Foundation.h>

@interface WPCrashReporter : NSObject
@property (nonatomic, assign) BOOL isInstalled;
- (void)installWithSessionId:(NSString *)sessionId;
- (void)recordException:(NSException *)exception;
- (NSString *)symbolicateAddress:(uint64_t)address loadAddress:(uint64_t)loadAddress;
- (NSDictionary *)generateCrashReport;
@end
