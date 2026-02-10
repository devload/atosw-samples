// CrashHandler.swift — Crash handling simulation
import Foundation

// Line 5
class CrashHandler {
    private var isInstalled = false                   // line 6
    private var crashLog: [String] = []               // line 7

    // Line 9
    func install() {
        guard !isInstalled else { return }            // line 10
        isInstalled = true                            // line 11
        print("CrashHandler installed")               // line 12
    }

    // Line 15
    func recordException(_ message: String, stackTrace: [String]) {
        let entry = formatCrashEntry(                 // line 16
            message: message,                         // line 17
            trace: stackTrace                         // line 18
        )
        crashLog.append(entry)                        // line 20
        flushIfNeeded()                               // line 21
    }

    // Line 24
    func symbolicate(address: UInt64, loadAddress: UInt64) -> String {
        let fileAddress = address - loadAddress       // line 25
        let hex = String(format: "0x%llx", fileAddress) // line 26
        return "Symbol at \(hex)"                     // line 27
    }

    // Line 30
    private func formatCrashEntry(message: String, trace: [String]) -> String {
        let timestamp = Date().timeIntervalSince1970  // line 31
        let traceStr = trace.joined(separator: "\n")  // line 32
        return "[\(timestamp)] \(message)\n\(traceStr)" // line 33
    }

    // Line 36
    private func flushIfNeeded() {
        if crashLog.count > 10 {                      // line 37
            let batch = Array(crashLog.prefix(10))    // line 38
            crashLog.removeFirst(10)                  // line 39
            sendToServer(batch)                       // line 40
        }
    }

    // Line 44
    private func sendToServer(_ entries: [String]) {
        let payload = entries.joined(separator: "\n---\n") // line 45
        print("Sending \(payload.count) bytes to server")  // line 46
    }
}
