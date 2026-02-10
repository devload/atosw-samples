// WPDateFormatter.h — Date formatting utilities
#import <Foundation/Foundation.h>

@interface WPDateFormatter : NSObject

+ (NSString *)iso8601String:(NSDate *)date;
+ (NSDate *)dateFromISO8601:(NSString *)string;
+ (NSString *)relativeTimeString:(NSDate *)date;
+ (NSString *)formatDuration:(NSTimeInterval)duration;
+ (NSInteger)daysBetween:(NSDate *)startDate and:(NSDate *)endDate;
+ (BOOL)isToday:(NSDate *)date;

@end
