// WPImageLoader.h — Image loading and caching
#import <Foundation/Foundation.h>

typedef void (^WPImageLoadCompletion)(NSData *imageData, NSError *error);

@interface WPImageLoader : NSObject

@property (nonatomic, strong) NSString *cacheDir;
@property (nonatomic, assign, readonly) NSInteger imageCacheSize;

- (instancetype)initWithCacheDir:(NSString *)cacheDir;
- (void)loadImageFromURL:(NSString *)url completion:(WPImageLoadCompletion)completion;
- (void)cacheImage:(NSData *)imageData forURL:(NSString *)url;
- (NSData *)cachedImageForURL:(NSString *)url;
- (void)clearImageCache;
- (void)prefetchURLs:(NSArray *)urls;
- (void)cancelLoad:(NSString *)url;
- (NSInteger)imageCacheSize;

@end
