// WPCryptoUtils.h — Cryptographic utility functions
#import <Foundation/Foundation.h>

@interface WPCryptoUtils : NSObject

+ (NSString *)sha256:(NSString *)input;
+ (NSString *)md5:(NSString *)input;
+ (NSString *)hmacSHA256:(NSString *)input key:(NSString *)key;
+ (NSData *)encryptData:(NSData *)data withKey:(NSString *)key;
+ (NSData *)decryptData:(NSData *)data withKey:(NSString *)key;
+ (NSData *)generateRandomBytes:(NSInteger)length;
+ (NSString *)base64Encode:(NSData *)data;
+ (NSData *)base64Decode:(NSString *)base64String;

@end
