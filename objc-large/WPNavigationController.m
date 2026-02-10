// WPNavigationController.m — Navigation stack controller
#import "WPNavigationController.h"

@implementation WPNavigationController

// Line 6
- (instancetype)initWithRootTitle:(NSString *)rootTitle {
    self = [super init]; // line 8
    if (self) {
        _viewStack = [[NSMutableArray alloc] init]; // line 10
        [_viewStack addObject:rootTitle]; // line 11
        _navigationBarHidden = NO; // line 12
        NSLog(@"[WPNavigationController] init with root: %@", rootTitle); // line 13
    }
    return self; // line 15
}

// Line 18
- (void)pushViewControllerWithTitle:(NSString *)title {
    NSLog(@"[WPNavigationController] push: %@", title); // line 20
    [self.viewStack addObject:title]; // line 21
    NSInteger depth = self.viewStack.count; // line 22
    NSLog(@"[WPNavigationController] stack depth now: %ld", (long)depth); // line 23
}

// Line 26
- (NSString *)popViewController {
    if (self.viewStack.count <= 1) { // line 28
        NSLog(@"[WPNavigationController] cannot pop root controller"); // line 29
        return self.viewStack.firstObject; // line 30
    }
    NSString *popped = self.viewStack.lastObject; // line 32
    [self.viewStack removeLastObject]; // line 33
    NSLog(@"[WPNavigationController] popped: %@, depth now: %lu", popped, (unsigned long)self.viewStack.count); // line 34
    return popped; // line 35
}

// Line 38
- (void)popToRoot {
    NSLog(@"[WPNavigationController] popToRoot"); // line 40
    NSString *root = self.viewStack.firstObject; // line 41
    NSInteger popped = self.viewStack.count - 1; // line 42
    [self.viewStack removeAllObjects]; // line 43
    [self.viewStack addObject:root]; // line 44
    NSLog(@"[WPNavigationController] popped %ld controllers, at root: %@", (long)popped, root); // line 45
}

// Line 48
- (void)setNavigationBarHidden:(BOOL)hidden {
    _navigationBarHidden = hidden; // line 50
    NSString *state = hidden ? @"hidden" : @"visible"; // line 51
    NSLog(@"[WPNavigationController] nav bar now %@", state); // line 52
}

// Line 55
- (NSString *)currentTitle {
    NSString *title = self.viewStack.lastObject; // line 57
    NSLog(@"[WPNavigationController] current title: %@", title); // line 58
    return title; // line 59
}

@end
