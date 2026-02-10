// AppDelegate.swift — iOS App Delegate simulation
import Foundation

// Line 5
class AppDelegate {
    var window: AnyObject?                          // line 6
    private var sessionId: String = ""              // line 7

    // Line 9
    func applicationDidFinishLaunching() -> Bool {
        sessionId = UUID().uuidString               // line 10
        print("App launched: \(sessionId)")         // line 11
        setupCrashReporter()                        // line 12
        initializeNetworking()                      // line 13
        return true                                 // line 14
    }

    // Line 17
    func applicationDidEnterBackground() {
        savePendingData()                           // line 18
        print("Entered background")                 // line 19
    }

    // Line 22
    private func setupCrashReporter() {
        let handler = CrashHandler()                // line 23
        handler.install()                           // line 24
        print("Crash reporter installed")           // line 25
    }

    // Line 28
    private func initializeNetworking() {
        let config = NetworkConfig(                 // line 29
            baseURL: "https://api.example.com",     // line 30
            timeout: 30                             // line 31
        )
        print("Network initialized: \(config)")    // line 33
    }

    // Line 36
    private func savePendingData() {
        let encoder = JSONEncoder()                 // line 37
        let data = ["session": sessionId]           // line 38
        if let json = try? encoder.encode(data) {   // line 39
            print("Saved \(json.count) bytes")      // line 40
        }
    }
}
