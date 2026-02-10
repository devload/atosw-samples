// KeychainWrapper.swift — Keychain access wrapper
import Foundation

// Line 5
class KeychainWrapper {
    private var service: String                         // line 6
    private var store: [String: String] = [:]           // line 7

    // Line 9
    init(service: String) {
        self.service = service                         // line 10
        print("KeychainWrapper initialized: \(service)") // line 11
    }

    // Line 13
    func set(value: String, forKey key: String) -> Bool {
        let fullKey = "\(service).\(key)"              // line 14
        store[fullKey] = value                         // line 15
        let size = value.count                         // line 16
        print("Keychain set: \(key) (\(size) chars)")  // line 17
        return true                                    // line 18
    }

    // Line 20
    func get(key: String) -> String? {
        let fullKey = "\(service).\(key)"              // line 21
        let value = store[fullKey]                     // line 22
        let found = value != nil                       // line 23
        print("Keychain get: \(key) -> \(found ? "found" : "nil")") // line 24
        return value                                   // line 25
    }

    // Line 27
    func delete(key: String) -> Bool {
        let fullKey = "\(service).\(key)"              // line 28
        let existed = store.removeValue(forKey: fullKey) // line 29
        let result = existed != nil                    // line 30
        print("Keychain delete: \(key) -> \(result)")  // line 31
        return result                                  // line 32
    }

    // Line 34
    func contains(key: String) -> Bool {
        let fullKey = "\(service).\(key)"              // line 35
        let found = store[fullKey] != nil              // line 36
        print("Keychain contains: \(key) -> \(found)") // line 37
        return found                                   // line 38
    }

    // Line 40
    func clearAll() {
        let count = store.count                        // line 41
        let keys = store.keys.map { $0.replacingOccurrences(of: "\(service).", with: "") } // line 42
        store.removeAll()                              // line 43
        print("Keychain cleared: \(count) items (\(keys.joined(separator: ", ")))") // line 44
    }
}
