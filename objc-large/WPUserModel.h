// WPUserModel.h — User data model
#import <Foundation/Foundation.h>

@interface WPUserModel : NSObject

@property (nonatomic, strong) NSString *userId;
@property (nonatomic, strong) NSString *name;
@property (nonatomic, strong) NSString *email;
@property (nonatomic, assign) NSInteger birthYear;

- (instancetype)initWithUserId:(NSString *)userId name:(NSString *)name;
- (NSString *)fullName;
- (NSInteger)age;
- (NSDictionary *)toJSON;
+ (instancetype)fromJSON:(NSDictionary *)json;
- (BOOL)isValid;
- (void)updateEmail:(NSString *)email;
- (NSComparisonResult)compareByName:(WPUserModel *)other;

@end
