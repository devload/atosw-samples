// WPAppDelegate.h — iOS App Delegate
#import <Foundation/Foundation.h>

@interface WPAppDelegate : NSObject
@property (nonatomic, strong) NSString *sessionId;
- (BOOL)applicationDidFinishLaunching;
- (void)applicationDidEnterBackground;
@end
