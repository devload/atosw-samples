// WPLogger.h — Logging utility (singleton)
#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, WPLogLevel) {
    WPLogLevelDebug = 0,
    WPLogLevelInfo = 1,
    WPLogLevelWarning = 2,
    WPLogLevelError = 3
};

@interface WPLogger : NSObject

@property (nonatomic, assign) WPLogLevel logLevel;

+ (instancetype)sharedLogger;
- (void)logDebug:(NSString *)message;
- (void)logInfo:(NSString *)message;
- (void)logWarning:(NSString *)message;
- (void)logError:(NSString *)message;
- (void)setLogLevel:(WPLogLevel)level;

@end
