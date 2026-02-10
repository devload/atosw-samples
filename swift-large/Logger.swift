// Logger.swift — Logging utility
import Foundation

// Line 5
class Logger {
    private var subsystem: String                       // line 6
    private var level: Int = 0                          // line 7
    private var logCount: Int = 0                       // line 8

    // Line 10
    init(subsystem: String) {
        self.subsystem = subsystem                     // line 11
        print("Logger initialized: \(subsystem)")      // line 12
    }

    // Line 14
    func debug(_ message: String) {
        guard level <= 0 else { return }               // line 15
        logCount += 1                                  // line 16
        let timestamp = Date().timeIntervalSince1970   // line 17
        print("[\(subsystem)] DEBUG [\(timestamp)]: \(message)") // line 18
    }

    // Line 20
    func info(_ message: String) {
        guard level <= 1 else { return }               // line 21
        logCount += 1                                  // line 22
        let timestamp = Date().timeIntervalSince1970   // line 23
        print("[\(subsystem)] INFO [\(timestamp)]: \(message)") // line 24
    }

    // Line 26
    func warning(_ message: String) {
        guard level <= 2 else { return }               // line 27
        logCount += 1                                  // line 28
        let timestamp = Date().timeIntervalSince1970   // line 29
        print("[\(subsystem)] WARNING [\(timestamp)]: \(message)") // line 30
    }

    // Line 32
    func error(_ message: String) {
        logCount += 1                                  // line 33
        let timestamp = Date().timeIntervalSince1970   // line 34
        let formatted = "[\(subsystem)] ERROR [\(timestamp)]: \(message)" // line 35
        print(formatted)                               // line 36
    }

    // Line 38
    func setLevel(_ newLevel: Int) {
        let old = level                                // line 39
        level = max(0, min(newLevel, 3))               // line 40
        let names = ["DEBUG", "INFO", "WARNING", "ERROR"] // line 41
        print("Log level: \(names[old]) -> \(names[level])") // line 42
    }
}
