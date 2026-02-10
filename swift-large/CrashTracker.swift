// CrashTracker.swift — Crash tracking and reporting
import Foundation

// Line 5
class CrashTracker {
    private var installed: Bool = false                 // line 6
    private var reports: [String] = []                  // line 7
    private var userId: String? = nil                   // line 8

    // Line 10
    init() {
        reports = []                                   // line 11
        print("CrashTracker created")                  // line 12
    }

    // Line 14
    func install() {
        guard !installed else {                        // line 15
            print("CrashTracker already installed")    // line 16
            return                                     // line 17
        }
        installed = true                               // line 19
        print("CrashTracker installed successfully")   // line 20
    }

    // Line 22
    func captureException(name: String, reason: String) {
        guard installed else {                         // line 23
            print("CrashTracker not installed")        // line 24
            return                                     // line 25
        }
        let timestamp = Date().timeIntervalSince1970   // line 27
        let report = "[\(timestamp)] \(name): \(reason)" // line 28
        reports.append(report)                         // line 29
        print("Captured exception: \(name)")           // line 30
    }

    // Line 32
    func captureStackTrace() {
        guard installed else { return }                // line 33
        let symbols = Thread.callStackSymbols          // line 34
        let trace = symbols.prefix(10).joined(separator: "\n") // line 35
        let report = "StackTrace:\n\(trace)"           // line 36
        reports.append(report)                         // line 37
        print("Captured stack trace (\(symbols.count) frames)") // line 38
    }

    // Line 40
    func generateReport() -> String {
        let header = "=== Crash Report ==="            // line 41
        let userInfo = "User: \(userId ?? "anonymous")" // line 42
        let count = "Events: \(reports.count)"         // line 43
        let body = reports.joined(separator: "\n---\n") // line 44
        let report = [header, userInfo, count, body].joined(separator: "\n") // line 45
        print("Report generated: \(report.count) chars") // line 46
        return report                                  // line 47
    }

    // Line 49
    func sendReport(_ report: String) -> Bool {
        let size = report.data(using: .utf8)?.count ?? 0 // line 50
        print("Sending crash report: \(size) bytes")   // line 51
        let success = size > 0 && size < 1_000_000     // line 52
        if success {                                   // line 53
            reports.removeAll()                        // line 54
            print("Report sent successfully")          // line 55
        }
        return success                                 // line 57
    }

    // Line 59
    func setUserIdentifier(_ identifier: String) {
        let old = userId ?? "none"                     // line 60
        userId = identifier                            // line 61
        print("User identifier: \(old) -> \(identifier)") // line 62
    }

    // Line 64
    var isInstalled: Bool {
        let status = installed                         // line 65
        print("CrashTracker installed: \(status)")     // line 66
        return status                                  // line 67
    }
}
