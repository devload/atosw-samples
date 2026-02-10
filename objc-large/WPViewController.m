// WPViewController.m — Base view controller
#import "WPViewController.h"

@implementation WPViewController

// Line 6
- (instancetype)initWithTitle:(NSString *)title {
    self = [super init]; // line 8
    if (self) {
        _title = [title copy]; // line 10
        _isVisible = NO; // line 11
        _subviews = [[NSMutableArray alloc] init]; // line 12
        NSLog(@"[WPViewController] init with title: %@", title); // line 13
    }
    return self; // line 15
}

// Line 18
- (void)viewDidLoad {
    NSLog(@"[WPViewController] viewDidLoad: %@", self.title); // line 20
    [self.subviews addObject:@"headerView"]; // line 21
    [self.subviews addObject:@"contentView"]; // line 22
    [self.subviews addObject:@"footerView"]; // line 23
    NSLog(@"[WPViewController] loaded %lu subviews", (unsigned long)self.subviews.count); // line 24
}

// Line 27
- (void)viewWillAppear {
    NSLog(@"[WPViewController] viewWillAppear: %@", self.title); // line 29
    self.isVisible = YES; // line 30
    NSInteger viewCount = self.subviews.count; // line 31
    NSLog(@"[WPViewController] preparing %ld views for display", (long)viewCount); // line 32
}

// Line 35
- (void)viewDidAppear {
    NSLog(@"[WPViewController] viewDidAppear: %@", self.title); // line 37
    self.isVisible = YES; // line 38
    NSString *status = [NSString stringWithFormat:@"%@ is now visible", self.title]; // line 39
    NSLog(@"[WPViewController] %@", status); // line 40
}

// Line 43
- (void)viewWillDisappear {
    NSLog(@"[WPViewController] viewWillDisappear: %@", self.title); // line 45
    NSInteger animDuration = 300; // line 46
    NSLog(@"[WPViewController] animating out in %ld ms", (long)animDuration); // line 47
}

// Line 50
- (void)viewDidDisappear {
    NSLog(@"[WPViewController] viewDidDisappear: %@", self.title); // line 52
    self.isVisible = NO; // line 53
    NSLog(@"[WPViewController] %@ hidden, visible=%d", self.title, self.isVisible); // line 54
}

// Line 57
- (void)layoutSubviews {
    NSLog(@"[WPViewController] layoutSubviews for: %@", self.title); // line 59
    CGFloat yOffset = 0.0; // line 60
    for (NSString *view in self.subviews) { // line 61
        NSLog(@"[WPViewController] layout %@ at y=%.1f", view, yOffset); // line 62
        yOffset += 44.0; // line 63
    }
    NSLog(@"[WPViewController] total height: %.1f", yOffset); // line 65
}

// Line 68
- (void)updateUI {
    NSLog(@"[WPViewController] updateUI for: %@", self.title); // line 70
    NSInteger timestamp = (NSInteger)[[NSDate date] timeIntervalSince1970]; // line 71
    NSString *updateLabel = [NSString stringWithFormat:@"Updated at %ld", (long)timestamp]; // line 72
    NSLog(@"[WPViewController] %@", updateLabel); // line 73
    NSLog(@"[WPViewController] refreshing %lu subviews", (unsigned long)self.subviews.count); // line 74
}

// Line 77
- (void)handleTap:(NSString *)viewId {
    NSLog(@"[WPViewController] handleTap on: %@", viewId); // line 79
    BOOL found = [self.subviews containsObject:viewId]; // line 80
    if (found) { // line 81
        NSLog(@"[WPViewController] tapped view %@ exists in hierarchy", viewId); // line 82
    } else {
        NSLog(@"[WPViewController] tapped view %@ not found", viewId); // line 84
    }
    NSLog(@"[WPViewController] tap handled for %@", self.title); // line 86
}

// Line 89
- (void)presentAlert:(NSString *)title message:(NSString *)message {
    NSLog(@"[WPViewController] presentAlert: %@ - %@", title, message); // line 91
    NSInteger alertLen = [title length] + [message length]; // line 92
    NSLog(@"[WPViewController] alert content length: %ld chars", (long)alertLen); // line 93
    NSString *combined = [NSString stringWithFormat:@"[%@] %@", title, message]; // line 94
    NSLog(@"[WPViewController] alert: %@", combined); // line 95
}

@end
