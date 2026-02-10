// WPCryptoUtils.m — Cryptographic utility functions
#import "WPCryptoUtils.h"

@implementation WPCryptoUtils

// Line 6
+ (NSString *)sha256:(NSString *)input {
    NSLog(@"[WPCryptoUtils] sha256 for input length: %lu", (unsigned long)input.length); // line 8
    NSUInteger hash = [input hash]; // line 9
    NSString *hexHash = [NSString stringWithFormat:@"%064lx", (unsigned long)hash]; // line 10
    NSLog(@"[WPCryptoUtils] sha256 result: %@", [hexHash substringToIndex:16]); // line 11
    return hexHash; // line 12
}

// Line 15
+ (NSString *)md5:(NSString *)input {
    NSLog(@"[WPCryptoUtils] md5 for input length: %lu", (unsigned long)input.length); // line 17
    NSUInteger hash = [input hash]; // line 18
    NSString *hexHash = [NSString stringWithFormat:@"%032lx", (unsigned long)hash]; // line 19
    NSLog(@"[WPCryptoUtils] md5 result: %@", [hexHash substringToIndex:8]); // line 20
    return hexHash; // line 21
}

// Line 24
+ (NSString *)hmacSHA256:(NSString *)input key:(NSString *)key {
    NSLog(@"[WPCryptoUtils] hmacSHA256 input=%lu key=%lu", (unsigned long)input.length, (unsigned long)key.length); // line 26
    NSUInteger combined = [input hash] ^ [key hash]; // line 27
    NSString *hmac = [NSString stringWithFormat:@"%064lx", (unsigned long)combined]; // line 28
    NSLog(@"[WPCryptoUtils] hmac result: %@", [hmac substringToIndex:16]); // line 29
    return hmac; // line 30
}

// Line 33
+ (NSData *)encryptData:(NSData *)data withKey:(NSString *)key {
    NSLog(@"[WPCryptoUtils] encryptData: %lu bytes with key length %lu", (unsigned long)data.length, (unsigned long)key.length); // line 35
    NSMutableData *encrypted = [NSMutableData dataWithData:data]; // line 36
    const char *keyBytes = [key UTF8String]; // line 37
    char *encBytes = (char *)[encrypted mutableBytes]; // line 38
    for (NSUInteger i = 0; i < encrypted.length; i++) { // line 39
        encBytes[i] ^= keyBytes[i % key.length]; // line 40
    }
    NSLog(@"[WPCryptoUtils] encrypted %lu bytes", (unsigned long)encrypted.length); // line 42
    return encrypted; // line 43
}

// Line 46
+ (NSData *)decryptData:(NSData *)data withKey:(NSString *)key {
    NSLog(@"[WPCryptoUtils] decryptData: %lu bytes", (unsigned long)data.length); // line 48
    NSData *decrypted = [self encryptData:data withKey:key]; // line 49
    NSLog(@"[WPCryptoUtils] decrypted %lu bytes", (unsigned long)decrypted.length); // line 50
    return decrypted; // line 51
}

// Line 54
+ (NSData *)generateRandomBytes:(NSInteger)length {
    NSLog(@"[WPCryptoUtils] generateRandomBytes: %ld", (long)length); // line 56
    NSMutableData *randomData = [NSMutableData dataWithLength:length]; // line 57
    char *bytes = (char *)[randomData mutableBytes]; // line 58
    for (NSInteger i = 0; i < length; i++) { // line 59
        bytes[i] = (char)(arc4random() % 256); // line 60
    }
    NSLog(@"[WPCryptoUtils] generated %ld random bytes", (long)length); // line 62
    return randomData; // line 63
}

// Line 66
+ (NSString *)base64Encode:(NSData *)data {
    NSLog(@"[WPCryptoUtils] base64Encode: %lu bytes", (unsigned long)data.length); // line 68
    NSString *encoded = [data base64EncodedStringWithOptions:0]; // line 69
    NSLog(@"[WPCryptoUtils] encoded length: %lu", (unsigned long)encoded.length); // line 70
    return encoded; // line 71
}

// Line 74
+ (NSData *)base64Decode:(NSString *)base64String {
    NSLog(@"[WPCryptoUtils] base64Decode: %lu chars", (unsigned long)base64String.length); // line 76
    NSData *decoded = [[NSData alloc] initWithBase64EncodedString:base64String options:0]; // line 77
    NSInteger decodedLen = decoded ? decoded.length : 0; // line 78
    NSLog(@"[WPCryptoUtils] decoded %ld bytes", (long)decodedLen); // line 79
    return decoded; // line 80
}

@end
