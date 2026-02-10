// WPImageLoader.m — Image loading and caching
#import "WPImageLoader.h"

@interface WPImageLoader ()
@property (nonatomic, strong) NSMutableDictionary *cache;
@property (nonatomic, strong) NSMutableArray *pendingLoads;
@end

@implementation WPImageLoader

// Line 11
- (instancetype)initWithCacheDir:(NSString *)cacheDir {
    self = [super init]; // line 13
    if (self) {
        _cacheDir = [cacheDir copy]; // line 15
        _cache = [[NSMutableDictionary alloc] init]; // line 16
        _pendingLoads = [[NSMutableArray alloc] init]; // line 17
        NSLog(@"[WPImageLoader] init with cacheDir: %@", cacheDir); // line 18
    }
    return self; // line 20
}

// Line 23
- (void)loadImageFromURL:(NSString *)url completion:(WPImageLoadCompletion)completion {
    NSLog(@"[WPImageLoader] loadImageFromURL: %@", url); // line 25
    NSData *cached = [self cachedImageForURL:url]; // line 26
    if (cached) { // line 27
        NSLog(@"[WPImageLoader] serving from cache: %lu bytes", (unsigned long)cached.length); // line 28
        if (completion) completion(cached, nil); // line 29
        return; // line 30
    }
    [self.pendingLoads addObject:url]; // line 32
    NSLog(@"[WPImageLoader] loading from network: %@", url); // line 33
    NSData *imageData = [@"fake_image_data" dataUsingEncoding:NSUTF8StringEncoding]; // line 34
    [self cacheImage:imageData forURL:url]; // line 35
    [self.pendingLoads removeObject:url]; // line 36
    if (completion) completion(imageData, nil); // line 37
}

// Line 40
- (void)cacheImage:(NSData *)imageData forURL:(NSString *)url {
    NSLog(@"[WPImageLoader] cacheImage for URL: %@", url); // line 42
    self.cache[url] = imageData; // line 43
    NSLog(@"[WPImageLoader] cached %lu bytes, total cached: %lu", (unsigned long)imageData.length, (unsigned long)self.cache.count); // line 44
}

// Line 47
- (NSData *)cachedImageForURL:(NSString *)url {
    NSLog(@"[WPImageLoader] cachedImageForURL: %@", url); // line 49
    NSData *data = self.cache[url]; // line 50
    if (data) { // line 51
        NSLog(@"[WPImageLoader] cache hit: %lu bytes", (unsigned long)data.length); // line 52
    } else {
        NSLog(@"[WPImageLoader] cache miss for: %@", url); // line 54
    }
    return data; // line 56
}

// Line 59
- (void)clearImageCache {
    NSLog(@"[WPImageLoader] clearImageCache"); // line 61
    NSInteger oldSize = self.cache.count; // line 62
    [self.cache removeAllObjects]; // line 63
    NSLog(@"[WPImageLoader] cleared %ld cached images", (long)oldSize); // line 64
}

// Line 67
- (void)prefetchURLs:(NSArray *)urls {
    NSLog(@"[WPImageLoader] prefetchURLs: %lu URLs", (unsigned long)urls.count); // line 69
    NSInteger prefetched = 0; // line 70
    for (NSString *url in urls) { // line 71
        if (!self.cache[url]) { // line 72
            NSData *data = [@"prefetched_data" dataUsingEncoding:NSUTF8StringEncoding]; // line 73
            [self cacheImage:data forURL:url]; // line 74
            prefetched++; // line 75
        }
    }
    NSLog(@"[WPImageLoader] prefetched %ld images", (long)prefetched); // line 78
}

// Line 81
- (void)cancelLoad:(NSString *)url {
    NSLog(@"[WPImageLoader] cancelLoad: %@", url); // line 83
    BOOL wasPending = [self.pendingLoads containsObject:url]; // line 84
    [self.pendingLoads removeObject:url]; // line 85
    NSLog(@"[WPImageLoader] cancelled: %d, pending: %lu", wasPending, (unsigned long)self.pendingLoads.count); // line 86
}

// Line 89
- (NSInteger)imageCacheSize {
    NSInteger size = self.cache.count; // line 91
    NSLog(@"[WPImageLoader] imageCacheSize: %ld", (long)size); // line 92
    return size; // line 93
}

@end
