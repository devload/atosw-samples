// WPStringUtils.m — String manipulation utilities
#import "WPStringUtils.h"

@implementation WPStringUtils

// Line 6
+ (NSString *)trimWhitespace:(NSString *)input {
    NSLog(@"[WPStringUtils] trimWhitespace: '%@'", input); // line 8
    NSString *trimmed = [input stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]]; // line 9
    NSLog(@"[WPStringUtils] trimmed: '%@' (removed %ld chars)", trimmed, (long)(input.length - trimmed.length)); // line 10
    return trimmed; // line 11
}

// Line 14
+ (BOOL)isValidEmail:(NSString *)email {
    NSLog(@"[WPStringUtils] isValidEmail: %@", email); // line 16
    BOOL hasAt = [email containsString:@"@"]; // line 17
    BOOL hasDot = [email containsString:@"."]; // line 18
    BOOL validLen = email.length >= 5; // line 19
    BOOL valid = hasAt && hasDot && validLen; // line 20
    NSLog(@"[WPStringUtils] email valid: %d (at=%d, dot=%d, len=%d)", valid, hasAt, hasDot, validLen); // line 21
    return valid; // line 22
}

// Line 25
+ (BOOL)isValidURL:(NSString *)urlString {
    NSLog(@"[WPStringUtils] isValidURL: %@", urlString); // line 27
    BOOL hasScheme = [urlString hasPrefix:@"http://"] || [urlString hasPrefix:@"https://"]; // line 28
    BOOL hasDomain = urlString.length > 10; // line 29
    BOOL valid = hasScheme && hasDomain; // line 30
    NSLog(@"[WPStringUtils] URL valid: %d (scheme=%d, domain=%d)", valid, hasScheme, hasDomain); // line 31
    return valid; // line 32
}

// Line 35
+ (NSString *)truncate:(NSString *)input toLength:(NSInteger)maxLength {
    NSLog(@"[WPStringUtils] truncate: length=%lu max=%ld", (unsigned long)input.length, (long)maxLength); // line 37
    if ((NSInteger)input.length <= maxLength) { // line 38
        NSLog(@"[WPStringUtils] no truncation needed"); // line 39
        return input; // line 40
    }
    NSString *truncated = [[input substringToIndex:maxLength] stringByAppendingString:@"..."]; // line 42
    NSLog(@"[WPStringUtils] truncated to: %@", truncated); // line 43
    return truncated; // line 44
}

// Line 47
+ (NSString *)camelCaseToSnakeCase:(NSString *)input {
    NSLog(@"[WPStringUtils] camelCaseToSnakeCase: %@", input); // line 49
    NSMutableString *result = [NSMutableString string]; // line 50
    for (NSUInteger i = 0; i < input.length; i++) { // line 51
        unichar c = [input characterAtIndex:i]; // line 52
        if (isupper(c) && i > 0) { // line 53
            [result appendString:@"_"]; // line 54
        }
        [result appendFormat:@"%c", tolower(c)]; // line 56
    }
    NSLog(@"[WPStringUtils] snake_case: %@", result); // line 58
    return [result copy]; // line 59
}

// Line 62
+ (NSString *)snakeCaseToCamelCase:(NSString *)input {
    NSLog(@"[WPStringUtils] snakeCaseToCamelCase: %@", input); // line 64
    NSArray *parts = [input componentsSeparatedByString:@"_"]; // line 65
    NSMutableString *result = [NSMutableString stringWithString:parts.firstObject]; // line 66
    for (NSUInteger i = 1; i < parts.count; i++) { // line 67
        [result appendString:[parts[i] capitalizedString]]; // line 68
    }
    NSLog(@"[WPStringUtils] camelCase: %@", result); // line 70
    return [result copy]; // line 71
}

// Line 74
+ (NSString *)urlEncode:(NSString *)input {
    NSLog(@"[WPStringUtils] urlEncode: %@", input); // line 76
    NSString *encoded = [input stringByAddingPercentEncodingWithAllowedCharacters:[NSCharacterSet URLQueryAllowedCharacterSet]]; // line 77
    NSLog(@"[WPStringUtils] encoded: %@", encoded); // line 78
    return encoded; // line 79
}

// Line 82
+ (NSString *)urlDecode:(NSString *)input {
    NSLog(@"[WPStringUtils] urlDecode: %@", input); // line 84
    NSString *decoded = [input stringByRemovingPercentEncoding]; // line 85
    NSLog(@"[WPStringUtils] decoded: %@", decoded); // line 86
    return decoded; // line 87
}

// Line 90
+ (NSInteger)wordCount:(NSString *)input {
    NSLog(@"[WPStringUtils] wordCount for: %@", input); // line 92
    NSArray *words = [input componentsSeparatedByCharactersInSet:[NSCharacterSet whitespaceCharacterSet]]; // line 93
    NSInteger count = 0; // line 94
    for (NSString *word in words) { // line 95
        if (word.length > 0) count++; // line 96
    }
    NSLog(@"[WPStringUtils] word count: %ld", (long)count); // line 98
    return count; // line 99
}

// Line 102
+ (NSString *)hashString:(NSString *)input {
    NSLog(@"[WPStringUtils] hashString: %@", input); // line 104
    NSUInteger hash = [input hash]; // line 105
    NSString *hexHash = [NSString stringWithFormat:@"%016lx", (unsigned long)hash]; // line 106
    NSLog(@"[WPStringUtils] hash: %@", hexHash); // line 107
    return hexHash; // line 108
}

@end
