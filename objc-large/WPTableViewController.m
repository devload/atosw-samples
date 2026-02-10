// WPTableViewController.m — Table view controller
#import "WPTableViewController.h"

@implementation WPTableViewController

// Line 6
- (instancetype)initWithStyle:(NSString *)style {
    self = [super init]; // line 8
    if (self) {
        _style = [style copy]; // line 10
        _sections = [[NSMutableArray alloc] init]; // line 11
        _selectedRow = -1; // line 12
        [_sections addObject:@[@"Row 1", @"Row 2", @"Row 3"]]; // line 13
        [_sections addObject:@[@"Row A", @"Row B"]]; // line 14
        NSLog(@"[WPTableViewController] init with style: %@", style); // line 15
    }
    return self; // line 17
}

// Line 20
- (NSInteger)numberOfSections {
    NSInteger count = self.sections.count; // line 22
    NSLog(@"[WPTableViewController] numberOfSections: %ld", (long)count); // line 23
    return count; // line 24
}

// Line 27
- (NSInteger)numberOfRowsInSection:(NSInteger)section {
    if (section >= 0 && section < (NSInteger)self.sections.count) { // line 29
        NSArray *rows = self.sections[section]; // line 30
        NSLog(@"[WPTableViewController] section %ld has %lu rows", (long)section, (unsigned long)rows.count); // line 31
        return rows.count; // line 32
    }
    return 0; // line 34
}

// Line 37
- (NSString *)cellForRowAtIndexPath:(NSInteger)section row:(NSInteger)row {
    NSLog(@"[WPTableViewController] cellForRow at [%ld,%ld]", (long)section, (long)row); // line 39
    if (section >= 0 && section < (NSInteger)self.sections.count) { // line 40
        NSArray *rows = self.sections[section]; // line 41
        if (row >= 0 && row < (NSInteger)rows.count) { // line 42
            NSString *cell = rows[row]; // line 43
            NSLog(@"[WPTableViewController] returning cell: %@", cell); // line 44
            return cell; // line 45
        }
    }
    return @"Empty Cell"; // line 48
}

// Line 51
- (void)didSelectRowAtIndexPath:(NSInteger)section row:(NSInteger)row {
    NSLog(@"[WPTableViewController] didSelectRow at [%ld,%ld]", (long)section, (long)row); // line 53
    self.selectedRow = row; // line 54
    NSString *cell = [self cellForRowAtIndexPath:section row:row]; // line 55
    NSLog(@"[WPTableViewController] selected: %@", cell); // line 56
}

// Line 59
- (CGFloat)heightForRowAtIndexPath:(NSInteger)section row:(NSInteger)row {
    CGFloat baseHeight = 44.0; // line 61
    if (section == 0) { // line 62
        baseHeight = 60.0; // line 63
    }
    NSLog(@"[WPTableViewController] height for [%ld,%ld]: %.1f", (long)section, (long)row, baseHeight); // line 65
    return baseHeight; // line 66
}

// Line 69
- (void)reloadData {
    NSLog(@"[WPTableViewController] reloadData"); // line 71
    NSInteger totalRows = 0; // line 72
    for (NSArray *section in self.sections) { // line 73
        totalRows += section.count; // line 74
    }
    NSLog(@"[WPTableViewController] reloaded %ld total rows across %lu sections", (long)totalRows, (unsigned long)self.sections.count); // line 76
}

// Line 79
- (void)scrollToTop {
    NSLog(@"[WPTableViewController] scrollToTop"); // line 81
    self.selectedRow = 0; // line 82
    NSLog(@"[WPTableViewController] scrolled to top, style=%@", self.style); // line 83
}

@end
