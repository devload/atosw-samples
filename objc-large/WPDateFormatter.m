// WPDateFormatter.m — Date formatting utilities
#import "WPDateFormatter.h"

@implementation WPDateFormatter

// Line 6
+ (NSString *)iso8601String:(NSDate *)date {
    NSLog(@"[WPDateFormatter] iso8601String"); // line 8
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init]; // line 9
    [fmt setDateFormat:@"yyyy-MM-dd'T'HH:mm:ss'Z'"]; // line 10
    [fmt setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC"]]; // line 11
    NSString *result = [fmt stringFromDate:date]; // line 12
    NSLog(@"[WPDateFormatter] ISO8601: %@", result); // line 13
    return result; // line 14
}

// Line 17
+ (NSDate *)dateFromISO8601:(NSString *)string {
    NSLog(@"[WPDateFormatter] dateFromISO8601: %@", string); // line 19
    NSDateFormatter *fmt = [[NSDateFormatter alloc] init]; // line 20
    [fmt setDateFormat:@"yyyy-MM-dd'T'HH:mm:ss'Z'"]; // line 21
    [fmt setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC"]]; // line 22
    NSDate *date = [fmt dateFromString:string]; // line 23
    NSLog(@"[WPDateFormatter] parsed date: %@", date); // line 24
    return date; // line 25
}

// Line 28
+ (NSString *)relativeTimeString:(NSDate *)date {
    NSLog(@"[WPDateFormatter] relativeTimeString"); // line 30
    NSTimeInterval diff = [[NSDate date] timeIntervalSinceDate:date]; // line 31
    NSString *result; // line 32
    if (diff < 60) { // line 33
        result = @"just now"; // line 34
    } else if (diff < 3600) { // line 35
        result = [NSString stringWithFormat:@"%ld minutes ago", (long)(diff / 60)]; // line 36
    } else if (diff < 86400) { // line 37
        result = [NSString stringWithFormat:@"%ld hours ago", (long)(diff / 3600)]; // line 38
    } else {
        result = [NSString stringWithFormat:@"%ld days ago", (long)(diff / 86400)]; // line 40
    }
    NSLog(@"[WPDateFormatter] relative: %@", result); // line 42
    return result; // line 43
}

// Line 46
+ (NSString *)formatDuration:(NSTimeInterval)duration {
    NSLog(@"[WPDateFormatter] formatDuration: %.2f seconds", duration); // line 48
    NSInteger hours = (NSInteger)(duration / 3600); // line 49
    NSInteger minutes = (NSInteger)((duration - hours * 3600) / 60); // line 50
    NSInteger seconds = (NSInteger)(duration - hours * 3600 - minutes * 60); // line 51
    NSString *result = [NSString stringWithFormat:@"%02ld:%02ld:%02ld", (long)hours, (long)minutes, (long)seconds]; // line 52
    NSLog(@"[WPDateFormatter] formatted: %@", result); // line 53
    return result; // line 54
}

// Line 57
+ (NSInteger)daysBetween:(NSDate *)startDate and:(NSDate *)endDate {
    NSLog(@"[WPDateFormatter] daysBetween"); // line 59
    NSTimeInterval diff = [endDate timeIntervalSinceDate:startDate]; // line 60
    NSInteger days = (NSInteger)(diff / 86400); // line 61
    NSLog(@"[WPDateFormatter] days between: %ld", (long)days); // line 62
    return days < 0 ? -days : days; // line 63
}

// Line 66
+ (BOOL)isToday:(NSDate *)date {
    NSLog(@"[WPDateFormatter] isToday"); // line 68
    NSCalendar *cal = [NSCalendar currentCalendar]; // line 69
    BOOL result = [cal isDateInToday:date]; // line 70
    NSLog(@"[WPDateFormatter] isToday: %d", result); // line 71
    return result; // line 72
}

@end
