// WPSessionManager.h — Session lifecycle manager (singleton)
#import <Foundation/Foundation.h>

@interface WPSessionManager : NSObject

@property (nonatomic, strong, readonly) NSString *currentSessionId;
@property (nonatomic, assign, readonly) BOOL isActive;

+ (instancetype)sharedInstance;
- (void)startSession;
- (void)endSession;
- (NSString *)currentSessionId;
- (NSTimeInterval)sessionDuration;
- (BOOL)isActive;
- (void)refreshToken;
- (BOOL)validateSession;
- (void)saveSessionData:(NSDictionary *)data;
- (NSDictionary *)loadSessionData;

@end
