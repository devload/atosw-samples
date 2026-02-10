// AnalyticsEngine.swift — Analytics event tracking engine
import Foundation

// Line 5
class AnalyticsEngine {
    private var apiKey: String                          // line 6
    private var events: [[String: Any]] = []           // line 7
    private var userId: String? = nil                   // line 8

    // Line 10
    init(apiKey: String) {
        self.apiKey = apiKey                           // line 11
        print("AnalyticsEngine initialized: key=\(apiKey.prefix(8))...") // line 12
    }

    // Line 14
    func track(event: String) {
        let entry: [String: Any] = [                   // line 15
            "name": event,                             // line 16
            "timestamp": Date().timeIntervalSince1970, // line 17
            "userId": userId ?? "anonymous"            // line 18
        ]
        events.append(entry)                           // line 20
        print("Tracked event: \(event)")               // line 21
    }

    // Line 23
    func track(event: String, properties: [String: String]) {
        var entry: [String: Any] = [                   // line 24
            "name": event,                             // line 25
            "timestamp": Date().timeIntervalSince1970  // line 26
        ]
        for (key, value) in properties {               // line 28
            entry["prop_\(key)"] = value               // line 29
        }
        events.append(entry)                           // line 31
        print("Tracked \(event) with \(properties.count) properties") // line 32
    }

    // Line 34
    func trackScreen(_ screenName: String) {
        let entry: [String: Any] = [                   // line 35
            "type": "screen_view",                     // line 36
            "screen": screenName,                      // line 37
            "timestamp": Date().timeIntervalSince1970  // line 38
        ]
        events.append(entry)                           // line 40
        print("Screen tracked: \(screenName)")         // line 41
    }

    // Line 43
    func identify(userId: String) {
        let old = self.userId ?? "anonymous"           // line 44
        self.userId = userId                           // line 45
        print("Identified user: \(old) -> \(userId)")  // line 46
    }

    // Line 48
    func flush() {
        let count = events.count                       // line 49
        guard count > 0 else {                         // line 50
            print("No events to flush")                // line 51
            return                                     // line 52
        }
        print("Flushing \(count) events to server")   // line 54
        let totalSize = events.description.count       // line 55
        events.removeAll()                             // line 56
        print("Flushed \(totalSize) bytes")            // line 57
    }

    // Line 59
    func reset() {
        let eventCount = events.count                  // line 60
        events.removeAll()                             // line 61
        userId = nil                                   // line 62
        print("Analytics reset: cleared \(eventCount) events") // line 63
    }

    // Line 65
    func pendingEventCount() -> Int {
        let count = events.count                       // line 66
        print("Pending events: \(count)")              // line 67
        return count                                   // line 68
    }
}
