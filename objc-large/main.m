// main.m — Entry point for large Objective-C test app
#import <Foundation/Foundation.h>
#import "WPApplication.h"
#import "WPViewController.h"
#import "WPTableViewController.h"
#import "WPNavigationController.h"
#import "WPUserModel.h"
#import "WPSessionManager.h"
#import "WPNetworkClient.h"
#import "WPAPIRouter.h"
#import "WPCacheManager.h"
#import "WPDatabaseManager.h"
#import "WPCrashReporter.h"
#import "WPLogger.h"
#import "WPAnalytics.h"
#import "WPImageLoader.h"
#import "WPCryptoUtils.h"
#import "WPDateFormatter.h"
#import "WPStringUtils.h"
#import "WPNotificationHandler.h"
#import "WPKeychain.h"

// Line 23
int main(int argc, const char * argv[]) {
    @autoreleasepool {
        NSLog(@"=== Large ObjC Test App Starting ==="); // line 26

        WPApplication *app = [[WPApplication alloc] initWithBundleId:@"com.whatap.largetest"]; // line 28
        [app didFinishLaunching]; // line 29

        WPViewController *vc = [[WPViewController alloc] initWithTitle:@"Main"]; // line 31
        [vc viewDidLoad]; // line 32

        WPTableViewController *tableVC = [[WPTableViewController alloc] initWithStyle:@"plain"]; // line 34
        [tableVC reloadData]; // line 35

        WPNavigationController *nav = [[WPNavigationController alloc] initWithRootTitle:@"Home"]; // line 37
        [nav pushViewControllerWithTitle:@"Detail"]; // line 38

        WPUserModel *user = [[WPUserModel alloc] initWithUserId:@"usr_001" name:@"Test User"]; // line 40
        NSLog(@"User: %@", [user fullName]); // line 41

        WPSessionManager *session = [WPSessionManager sharedInstance]; // line 43
        [session startSession]; // line 44

        WPNetworkClient *client = [[WPNetworkClient alloc] initWithBaseURL:@"https://api.whatap.io"]; // line 46
        NSLog(@"API URL: %@", [client buildURLForEndpoint:@"users"]); // line 47

        WPAPIRouter *router = [[WPAPIRouter alloc] initWithVersion:@"v2"]; // line 49
        NSLog(@"Users EP: %@", [router usersEndpoint]); // line 50

        WPCacheManager *cache = [[WPCacheManager alloc] initWithCapacity:100]; // line 52
        [cache setObject:@"cached_value" forKey:@"test_key"]; // line 53

        WPDatabaseManager *db = [[WPDatabaseManager alloc] initWithPath:@"/tmp/test.db"]; // line 55
        [db open]; // line 56

        WPCrashReporter *crash = [[WPCrashReporter alloc] initWithAppId:@"app_001"]; // line 58
        [crash installHandler]; // line 59

        WPLogger *logger = [WPLogger sharedLogger]; // line 61
        [logger logInfo:@"App initialized"]; // line 62

        WPAnalytics *analytics = [[WPAnalytics alloc] initWithApiKey:@"ak_test_123"]; // line 64
        [analytics trackEvent:@"app_start"]; // line 65

        WPImageLoader *imgLoader = [[WPImageLoader alloc] initWithCacheDir:@"/tmp/img_cache"]; // line 67
        NSLog(@"Image cache size: %ld", (long)[imgLoader imageCacheSize]); // line 68

        NSString *hash = [WPCryptoUtils sha256:@"hello world"]; // line 70
        NSLog(@"SHA256: %@", hash); // line 71

        NSString *iso = [WPDateFormatter iso8601String:[NSDate date]]; // line 73
        NSLog(@"Now: %@", iso); // line 74

        NSString *trimmed = [WPStringUtils trimWhitespace:@"  hello  "]; // line 76
        NSLog(@"Trimmed: '%@'", trimmed); // line 77

        WPNotificationHandler *notif = [[WPNotificationHandler alloc] initWithAppId:@"app_001"]; // line 79
        [notif registerForNotifications]; // line 80

        [WPKeychain setString:@"secret_token" forKey:@"auth_token"]; // line 82
        NSLog(@"Keychain: %@", [WPKeychain stringForKey:@"auth_token"]); // line 83

        [session endSession]; // line 85
        [db close]; // line 86
        [app willTerminate]; // line 87

        NSLog(@"=== Large ObjC Test App Finished ==="); // line 89
    }
    return 0; // line 91
}
