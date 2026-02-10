// WPViewController.h — Base view controller
#import <Foundation/Foundation.h>

@interface WPViewController : NSObject

@property (nonatomic, strong) NSString *title;
@property (nonatomic, assign) BOOL isVisible;
@property (nonatomic, strong) NSMutableArray *subviews;

- (instancetype)initWithTitle:(NSString *)title;
- (void)viewDidLoad;
- (void)viewWillAppear;
- (void)viewDidAppear;
- (void)viewWillDisappear;
- (void)viewDidDisappear;
- (void)layoutSubviews;
- (void)updateUI;
- (void)handleTap:(NSString *)viewId;
- (void)presentAlert:(NSString *)title message:(NSString *)message;

@end
