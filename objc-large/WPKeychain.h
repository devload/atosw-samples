// WPKeychain.h — Keychain access wrapper
#import <Foundation/Foundation.h>

@interface WPKeychain : NSObject

+ (BOOL)setString:(NSString *)value forKey:(NSString *)key;
+ (NSString *)stringForKey:(NSString *)key;
+ (BOOL)deleteKey:(NSString *)key;
+ (BOOL)containsKey:(NSString *)key;
+ (void)clearAll;
+ (NSArray *)allKeys;

@end
