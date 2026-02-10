// WPNavigationController.h — Navigation stack controller
#import <Foundation/Foundation.h>

@interface WPNavigationController : NSObject

@property (nonatomic, strong) NSMutableArray *viewStack;
@property (nonatomic, assign) BOOL navigationBarHidden;

- (instancetype)initWithRootTitle:(NSString *)rootTitle;
- (void)pushViewControllerWithTitle:(NSString *)title;
- (NSString *)popViewController;
- (void)popToRoot;
- (void)setNavigationBarHidden:(BOOL)hidden;
- (NSString *)currentTitle;

@end
