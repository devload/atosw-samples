// WPApplication.h — Application lifecycle manager
#import <Foundation/Foundation.h>

@interface WPApplication : NSObject

@property (nonatomic, strong) NSString *bundleId;
@property (nonatomic, assign) BOOL isActive;
@property (nonatomic, assign) BOOL isBackground;

- (instancetype)initWithBundleId:(NSString *)bundleId;
- (void)didFinishLaunching;
- (void)didBecomeActive;
- (void)willResignActive;
- (void)didEnterBackground;
- (void)willTerminate;
- (BOOL)openURL:(NSString *)urlString;
- (void)handleMemoryWarning;

@end
