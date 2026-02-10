// NetworkConfig.swift — Network configuration
import Foundation

// Line 5
struct NetworkConfig: CustomStringConvertible {
    let baseURL: String                                  // line 6
    let timeout: Int                                     // line 7

    // Line 9
    var description: String {
        return "NetworkConfig(url=\(baseURL), timeout=\(timeout))" // line 10
    }

    // Line 13
    func buildRequest(path: String) -> URLRequest {
        let url = URL(string: "\(baseURL)/\(path)")!    // line 14
        var request = URLRequest(url: url)               // line 15
        request.timeoutInterval = TimeInterval(timeout)  // line 16
        return request                                   // line 17
    }
}

// Line 21
class APIClient {
    private let config: NetworkConfig                    // line 22

    // Line 24
    init(config: NetworkConfig) {
        self.config = config                             // line 25
    }

    // Line 28
    func fetchData(endpoint: String, completion: @escaping (Data?) -> Void) {
        let request = config.buildRequest(path: endpoint) // line 29
        print("Fetching: \(request.url?.absoluteString ?? "nil")") // line 30
        completion(nil)                                  // line 31
    }

    // Line 34
    func postCrashReport(_ report: String) -> Bool {
        let data = report.data(using: .utf8)             // line 35
        guard let payload = data else { return false }   // line 36
        print("Posting crash report: \(payload.count) bytes") // line 37
        return true                                      // line 38
    }
}
