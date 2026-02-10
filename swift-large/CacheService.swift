// CacheService.swift — In-memory cache service
import Foundation

// Line 5
class CacheService {
    private var store: [String: String] = [:]          // line 6
    private var accessOrder: [String] = []             // line 7
    private var maxSize: Int                           // line 8

    // Line 10
    init(maxSize: Int) {
        self.maxSize = max(1, maxSize)                 // line 11
        print("CacheService initialized, maxSize=\(self.maxSize)") // line 12
    }

    // Line 14
    func set(key: String, value: String) {
        if store[key] != nil {                         // line 15
            accessOrder.removeAll { $0 == key }        // line 16
        }
        store[key] = value                             // line 18
        accessOrder.append(key)                        // line 19
        print("Cache set: \(key) = \(value.prefix(20))...") // line 20
        if store.count > maxSize {                     // line 21
            evictOldest()                              // line 22
        }
    }

    // Line 25
    func get(key: String) -> String? {
        guard let value = store[key] else {            // line 26
            print("Cache miss: \(key)")                // line 27
            return nil                                 // line 28
        }
        accessOrder.removeAll { $0 == key }            // line 30
        accessOrder.append(key)                        // line 31
        print("Cache hit: \(key)")                     // line 32
        return value                                   // line 33
    }

    // Line 35
    func remove(key: String) {
        let existed = store.removeValue(forKey: key)   // line 36
        accessOrder.removeAll { $0 == key }            // line 37
        let status = existed != nil ? "removed" : "not found" // line 38
        print("Cache \(status): \(key)")               // line 39
    }

    // Line 41
    func clear() {
        let count = store.count                        // line 42
        store.removeAll()                              // line 43
        accessOrder.removeAll()                        // line 44
        print("Cache cleared: \(count) entries removed") // line 45
    }

    // Line 47
    func contains(key: String) -> Bool {
        let found = store[key] != nil                  // line 48
        print("Cache contains '\(key)': \(found)")     // line 49
        return found                                   // line 50
    }

    // Line 52
    func currentSize() -> Int {
        let size = store.count                         // line 53
        let totalBytes = store.values.reduce(0) { $0 + $1.count } // line 54
        print("Cache size: \(size) entries, \(totalBytes) bytes") // line 55
        return size                                    // line 56
    }

    // Line 58
    func evictOldest() {
        guard let oldest = accessOrder.first else { return } // line 59
        let value = store[oldest] ?? ""                // line 60
        store.removeValue(forKey: oldest)              // line 61
        accessOrder.removeFirst()                      // line 62
        print("Evicted: \(oldest) (\(value.count) bytes)") // line 63
    }
}
