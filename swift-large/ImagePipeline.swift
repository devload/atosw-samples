// ImagePipeline.swift — Image loading and caching pipeline
import Foundation

// Line 5
class ImagePipeline {
    private var cache: [String: Data] = [:]            // line 6
    private var cacheDirectory: String                  // line 7
    private var pendingLoads: Set<String> = []          // line 8

    // Line 10
    init(cacheDirectory: String) {
        self.cacheDirectory = cacheDirectory            // line 11
        print("ImagePipeline initialized: \(cacheDirectory)") // line 12
    }

    // Line 14
    func load(url: String, completion: @escaping (Data?) -> Void) {
        if let cached = cached(for: url) {             // line 15
            print("Image loaded from cache: \(url)")   // line 16
            completion(cached)                         // line 17
            return                                     // line 18
        }
        pendingLoads.insert(url)                       // line 20
        let mockData = url.data(using: .utf8)!         // line 21
        self.cache(image: mockData, for: url)          // line 22
        pendingLoads.remove(url)                       // line 23
        print("Image loaded from network: \(url)")     // line 24
        completion(mockData)                           // line 25
    }

    // Line 27
    func cache(image: Data, for url: String) {
        let size = image.count                         // line 28
        cache[url] = image                             // line 29
        print("Cached image: \(url) (\(size) bytes)")  // line 30
    }

    // Line 32
    func cached(for url: String) -> Data? {
        let data = cache[url]                          // line 33
        let hit = data != nil                          // line 34
        print("Cache lookup '\(url)': \(hit ? "hit" : "miss")") // line 35
        return data                                    // line 36
    }

    // Line 38
    func clearCache() {
        let count = cache.count                        // line 39
        let totalSize = cache.values.reduce(0) { $0 + $1.count } // line 40
        cache.removeAll()                              // line 41
        print("Image cache cleared: \(count) items, \(totalSize) bytes") // line 42
    }

    // Line 44
    func prefetch(urls: [String]) {
        let newUrls = urls.filter { cache[$0] == nil } // line 45
        print("Prefetching \(newUrls.count) of \(urls.count) images") // line 46
        for url in newUrls {                           // line 47
            let mockData = url.data(using: .utf8)!     // line 48
            cache[url] = mockData                      // line 49
        }
        print("Prefetch complete")                     // line 51
    }

    // Line 53
    func cancel(url: String) {
        let wasPending = pendingLoads.remove(url)      // line 54
        let status = wasPending != nil ? "cancelled" : "not pending" // line 55
        print("Cancel \(url): \(status)")              // line 56
    }

    // Line 58
    func cacheSize() -> Int {
        let count = cache.count                        // line 59
        let totalBytes = cache.values.reduce(0) { $0 + $1.count } // line 60
        print("Image cache: \(count) items, \(totalBytes) bytes") // line 61
        return totalBytes                              // line 62
    }
}
