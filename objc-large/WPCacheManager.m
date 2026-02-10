// WPCacheManager.m — In-memory cache with eviction
#import "WPCacheManager.h"

@interface WPCacheManager ()
@property (nonatomic, strong) NSMutableDictionary *store;
@property (nonatomic, strong) NSMutableDictionary *timestamps;
@end

@implementation WPCacheManager

// Line 11
- (instancetype)initWithCapacity:(NSInteger)capacity {
    self = [super init]; // line 13
    if (self) {
        _capacity = capacity; // line 15
        _store = [[NSMutableDictionary alloc] init]; // line 16
        _timestamps = [[NSMutableDictionary alloc] init]; // line 17
        NSLog(@"[WPCacheManager] init with capacity: %ld", (long)capacity); // line 18
    }
    return self; // line 20
}

// Line 23
- (void)setObject:(id)object forKey:(NSString *)key {
    NSLog(@"[WPCacheManager] setObject for key: %@", key); // line 25
    if ((NSInteger)self.store.count >= self.capacity) { // line 26
        [self evictExpiredItems]; // line 27
    }
    self.store[key] = object; // line 29
    self.timestamps[key] = [NSDate date]; // line 30
    NSLog(@"[WPCacheManager] cached, size now: %lu", (unsigned long)self.store.count); // line 31
}

// Line 34
- (id)objectForKey:(NSString *)key {
    NSLog(@"[WPCacheManager] objectForKey: %@", key); // line 36
    id obj = self.store[key]; // line 37
    if (obj) { // line 38
        self.timestamps[key] = [NSDate date]; // line 39
        NSLog(@"[WPCacheManager] cache hit for key: %@", key); // line 40
    } else {
        NSLog(@"[WPCacheManager] cache miss for key: %@", key); // line 42
    }
    return obj; // line 44
}

// Line 47
- (void)removeObjectForKey:(NSString *)key {
    NSLog(@"[WPCacheManager] removeObjectForKey: %@", key); // line 49
    [self.store removeObjectForKey:key]; // line 50
    [self.timestamps removeObjectForKey:key]; // line 51
    NSLog(@"[WPCacheManager] removed, size now: %lu", (unsigned long)self.store.count); // line 52
}

// Line 55
- (void)clearCache {
    NSLog(@"[WPCacheManager] clearCache"); // line 57
    NSInteger oldSize = self.store.count; // line 58
    [self.store removeAllObjects]; // line 59
    [self.timestamps removeAllObjects]; // line 60
    NSLog(@"[WPCacheManager] cleared %ld items", (long)oldSize); // line 61
}

// Line 64
- (NSInteger)cacheSize {
    NSInteger size = self.store.count; // line 66
    NSLog(@"[WPCacheManager] cacheSize: %ld", (long)size); // line 67
    return size; // line 68
}

// Line 71
- (void)evictExpiredItems {
    NSLog(@"[WPCacheManager] evictExpiredItems"); // line 73
    NSDate *now = [NSDate date]; // line 74
    NSMutableArray *keysToRemove = [[NSMutableArray alloc] init]; // line 75
    for (NSString *key in self.timestamps) { // line 76
        NSTimeInterval age = [now timeIntervalSinceDate:self.timestamps[key]]; // line 77
        if (age > 300.0) { // line 78
            [keysToRemove addObject:key]; // line 79
        }
    }
    for (NSString *key in keysToRemove) { // line 82
        [self removeObjectForKey:key]; // line 83
    }
    NSLog(@"[WPCacheManager] evicted %lu expired items", (unsigned long)keysToRemove.count); // line 85
}

// Line 88
- (BOOL)containsKey:(NSString *)key {
    BOOL exists = self.store[key] != nil; // line 90
    NSLog(@"[WPCacheManager] containsKey %@: %d", key, exists); // line 91
    return exists; // line 92
}

@end
