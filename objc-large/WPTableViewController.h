// WPTableViewController.h — Table view controller
#import <Foundation/Foundation.h>

@interface WPTableViewController : NSObject

@property (nonatomic, strong) NSString *style;
@property (nonatomic, strong) NSMutableArray *sections;
@property (nonatomic, assign) NSInteger selectedRow;

- (instancetype)initWithStyle:(NSString *)style;
- (NSInteger)numberOfSections;
- (NSInteger)numberOfRowsInSection:(NSInteger)section;
- (NSString *)cellForRowAtIndexPath:(NSInteger)section row:(NSInteger)row;
- (void)didSelectRowAtIndexPath:(NSInteger)section row:(NSInteger)row;
- (CGFloat)heightForRowAtIndexPath:(NSInteger)section row:(NSInteger)row;
- (void)reloadData;
- (void)scrollToTop;

@end
