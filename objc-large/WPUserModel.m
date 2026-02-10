// WPUserModel.m — User data model
#import "WPUserModel.h"

@implementation WPUserModel

// Line 6
- (instancetype)initWithUserId:(NSString *)userId name:(NSString *)name {
    self = [super init]; // line 8
    if (self) {
        _userId = [userId copy]; // line 10
        _name = [name copy]; // line 11
        _email = @""; // line 12
        _birthYear = 1990; // line 13
        NSLog(@"[WPUserModel] init user: %@ (%@)", name, userId); // line 14
    }
    return self; // line 16
}

// Line 19
- (NSString *)fullName {
    NSString *full = [NSString stringWithFormat:@"User_%@_%@", self.userId, self.name]; // line 21
    NSLog(@"[WPUserModel] fullName: %@", full); // line 22
    return full; // line 23
}

// Line 26
- (NSInteger)age {
    NSCalendar *cal = [NSCalendar currentCalendar]; // line 28
    NSInteger currentYear = [cal component:NSCalendarUnitYear fromDate:[NSDate date]]; // line 29
    NSInteger computed = currentYear - self.birthYear; // line 30
    NSLog(@"[WPUserModel] age for %@: %ld", self.name, (long)computed); // line 31
    return computed; // line 32
}

// Line 35
- (NSDictionary *)toJSON {
    NSLog(@"[WPUserModel] toJSON for %@", self.userId); // line 37
    NSDictionary *json = @{ // line 38
        @"userId": self.userId ?: @"",
        @"name": self.name ?: @"",
        @"email": self.email ?: @"",
        @"birthYear": @(self.birthYear)
    }; // line 43
    NSLog(@"[WPUserModel] serialized %lu fields", (unsigned long)json.count); // line 44
    return json; // line 45
}

// Line 48
+ (instancetype)fromJSON:(NSDictionary *)json {
    NSString *uid = json[@"userId"] ?: @"unknown"; // line 50
    NSString *nm = json[@"name"] ?: @"Unknown"; // line 51
    WPUserModel *user = [[WPUserModel alloc] initWithUserId:uid name:nm]; // line 52
    user.email = json[@"email"] ?: @""; // line 53
    user.birthYear = [json[@"birthYear"] integerValue]; // line 54
    NSLog(@"[WPUserModel] fromJSON created user: %@", uid); // line 55
    return user; // line 56
}

// Line 59
- (BOOL)isValid {
    BOOL hasId = self.userId.length > 0; // line 61
    BOOL hasName = self.name.length > 0; // line 62
    BOOL valid = hasId && hasName; // line 63
    NSLog(@"[WPUserModel] isValid: %d (id=%d, name=%d)", valid, hasId, hasName); // line 64
    return valid; // line 65
}

// Line 68
- (void)updateEmail:(NSString *)email {
    NSString *oldEmail = self.email; // line 70
    self.email = [email copy]; // line 71
    NSLog(@"[WPUserModel] email updated from '%@' to '%@'", oldEmail, email); // line 72
    NSInteger atIndex = [email rangeOfString:@"@"].location; // line 73
    NSLog(@"[WPUserModel] domain starts at index: %ld", (long)atIndex); // line 74
}

// Line 77
- (NSComparisonResult)compareByName:(WPUserModel *)other {
    NSComparisonResult result = [self.name compare:other.name]; // line 79
    NSLog(@"[WPUserModel] compare %@ vs %@: %ld", self.name, other.name, (long)result); // line 80
    return result; // line 81
}

@end
