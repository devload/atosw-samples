// main.swift — Entry point
import Foundation

// Line 4
let delegate = AppDelegate()
_ = delegate.applicationDidFinishLaunching()

let handler = CrashHandler()
handler.recordException("Test crash", stackTrace: ["frame1", "frame2"])
let sym = handler.symbolicate(address: 0x104003A7C, loadAddress: 0x104000000)
print(sym)

delegate.applicationDidEnterBackground()

let client = APIClient(config: NetworkConfig(baseURL: "https://api.test.com", timeout: 10))
client.fetchData(endpoint: "crashes") { data in
    print("Got: \(String(describing: data))")
}
_ = client.postCrashReport("test report")
