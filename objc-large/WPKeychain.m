// WPKeychain.m — Keychain access wrapper
#import "WPKeychain.h"

static NSMutableDictionary *_keychainStore = nil;

@implementation WPKeychain

+ (void)initialize {
    if (!_keychainStore) {
        _keychainStore = [[NSMutableDictionary alloc] init];
    }
}

// Line 15
+ (BOOL)setString:(NSString *)value forKey:(NSString *)key {
    NSLog(@"[WPKeychain] setString for key: %@", key); // line 17
    if (!value || !key) { // line 18
        NSLog(@"[WPKeychain] ERROR: nil value or key"); // line 19
        return NO; // line 20
    }
    _keychainStore[key] = [value copy]; // line 22
    NSLog(@"[WPKeychain] stored value (%lu chars) for key: %@", (unsigned long)value.length, key); // line 23
    return YES; // line 24
}

// Line 27
+ (NSString *)stringForKey:(NSString *)key {
    NSLog(@"[WPKeychain] stringForKey: %@", key); // line 29
    NSString *value = _keychainStore[key]; // line 30
    if (value) { // line 31
        NSLog(@"[WPKeychain] found value for key: %@ (%lu chars)", key, (unsigned long)value.length); // line 32
    } else {
        NSLog(@"[WPKeychain] no value found for key: %@", key); // line 34
    }
    return value; // line 36
}

// Line 39
+ (BOOL)deleteKey:(NSString *)key {
    NSLog(@"[WPKeychain] deleteKey: %@", key); // line 41
    BOOL existed = _keychainStore[key] != nil; // line 42
    [_keychainStore removeObjectForKey:key]; // line 43
    NSLog(@"[WPKeychain] deleted key %@: existed=%d", key, existed); // line 44
    return existed; // line 45
}

// Line 48
+ (BOOL)containsKey:(NSString *)key {
    BOOL exists = _keychainStore[key] != nil; // line 50
    NSLog(@"[WPKeychain] containsKey %@: %d", key, exists); // line 51
    return exists; // line 52
}

// Line 55
+ (void)clearAll {
    NSLog(@"[WPKeychain] clearAll"); // line 57
    NSInteger count = _keychainStore.count; // line 58
    [_keychainStore removeAllObjects]; // line 59
    NSLog(@"[WPKeychain] cleared %ld keychain items", (long)count); // line 60
}

// Line 63
+ (NSArray *)allKeys {
    NSLog(@"[WPKeychain] allKeys"); // line 65
    NSArray *keys = [_keychainStore allKeys]; // line 66
    NSLog(@"[WPKeychain] returning %lu keys", (unsigned long)keys.count); // line 67
    return keys; // line 68
}

@end
