// WPCacheManager.h — In-memory cache with eviction
#import <Foundation/Foundation.h>

@interface WPCacheManager : NSObject

@property (nonatomic, assign) NSInteger capacity;
@property (nonatomic, assign, readonly) NSInteger cacheSize;

- (instancetype)initWithCapacity:(NSInteger)capacity;
- (void)setObject:(id)object forKey:(NSString *)key;
- (id)objectForKey:(NSString *)key;
- (void)removeObjectForKey:(NSString *)key;
- (void)clearCache;
- (NSInteger)cacheSize;
- (void)evictExpiredItems;
- (BOOL)containsKey:(NSString *)key;

@end
