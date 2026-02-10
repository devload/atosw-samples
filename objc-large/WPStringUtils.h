// WPStringUtils.h — String manipulation utilities
#import <Foundation/Foundation.h>

@interface WPStringUtils : NSObject

+ (NSString *)trimWhitespace:(NSString *)input;
+ (BOOL)isValidEmail:(NSString *)email;
+ (BOOL)isValidURL:(NSString *)urlString;
+ (NSString *)truncate:(NSString *)input toLength:(NSInteger)maxLength;
+ (NSString *)camelCaseToSnakeCase:(NSString *)input;
+ (NSString *)snakeCaseToCamelCase:(NSString *)input;
+ (NSString *)urlEncode:(NSString *)input;
+ (NSString *)urlDecode:(NSString *)input;
+ (NSInteger)wordCount:(NSString *)input;
+ (NSString *)hashString:(NSString *)input;

@end
