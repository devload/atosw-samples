// NetworkManager.swift — HTTP network manager
import Foundation

// Line 5
class NetworkManager {
    private var baseURL: String                        // line 6
    private var headers: [String: String] = [:]        // line 7
    private var timeoutSeconds: Int = 30               // line 8

    // Line 10
    init(baseURL: String) {
        self.baseURL = baseURL                         // line 11
        headers["Content-Type"] = "application/json"   // line 12
        headers["Accept"] = "application/json"         // line 13
        print("NetworkManager initialized: \(baseURL)") // line 14
    }

    // Line 16
    func get(endpoint: String) -> [String: Any] {
        let request = buildRequest(endpoint: endpoint, method: "GET") // line 17
        print("GET \(request)")                        // line 18
        let response: [String: Any] = ["status": 200, "endpoint": endpoint] // line 19
        return parseResponse(data: response)           // line 20
    }

    // Line 22
    func post(endpoint: String, body: [String: Any]) -> [String: Any] {
        let request = buildRequest(endpoint: endpoint, method: "POST") // line 23
        let bodySize = body.count                      // line 24
        print("POST \(request) with \(bodySize) fields") // line 25
        let response: [String: Any] = ["status": 201, "created": true] // line 26
        return parseResponse(data: response)           // line 27
    }

    // Line 29
    func put(endpoint: String, body: [String: Any]) -> [String: Any] {
        let request = buildRequest(endpoint: endpoint, method: "PUT") // line 30
        let bodyKeys = body.keys.joined(separator: ", ") // line 31
        print("PUT \(request) fields: \(bodyKeys)")    // line 32
        let response: [String: Any] = ["status": 200, "updated": true] // line 33
        return parseResponse(data: response)           // line 34
    }

    // Line 36
    func delete(endpoint: String) -> [String: Any] {
        let request = buildRequest(endpoint: endpoint, method: "DELETE") // line 37
        print("DELETE \(request)")                     // line 38
        let response: [String: Any] = ["status": 204] // line 39
        return response                                // line 40
    }

    // Line 42
    func upload(data: Data, to endpoint: String) -> Bool {
        let size = data.count                          // line 43
        let url = "\(baseURL)/\(endpoint)"             // line 44
        print("Uploading \(size) bytes to \(url)")     // line 45
        let success = size > 0                         // line 46
        print("Upload \(success ? "succeeded" : "failed")") // line 47
        return success                                 // line 48
    }

    // Line 50
    func download(from endpoint: String) -> Data? {
        let url = "\(baseURL)/\(endpoint)"             // line 51
        print("Downloading from \(url)")               // line 52
        let mockData = url.data(using: .utf8)          // line 53
        let size = mockData?.count ?? 0                // line 54
        print("Downloaded \(size) bytes")              // line 55
        return mockData                                // line 56
    }

    // Line 58
    func setHeader(key: String, value: String) {
        let old = headers[key]                         // line 59
        headers[key] = value                           // line 60
        print("Header \(key): \(old ?? "nil") -> \(value)") // line 61
    }

    // Line 63
    func setTimeout(_ seconds: Int) {
        let old = timeoutSeconds                       // line 64
        timeoutSeconds = max(1, min(seconds, 120))     // line 65
        print("Timeout changed: \(old)s -> \(timeoutSeconds)s") // line 66
    }

    // Line 68
    func buildRequest(endpoint: String, method: String) -> String {
        let url = "\(baseURL)/\(endpoint)"             // line 69
        let headerCount = headers.count                // line 70
        let desc = "\(method) \(url) [headers=\(headerCount), timeout=\(timeoutSeconds)s]" // line 71
        return desc                                    // line 72
    }

    // Line 74
    func parseResponse(data: [String: Any]) -> [String: Any] {
        var result = data                              // line 75
        result["parsedAt"] = Date().timeIntervalSince1970 // line 76
        result["fieldCount"] = data.count              // line 77
        let status = data["status"] as? Int ?? 0       // line 78
        print("Parsed response: status=\(status)")     // line 79
        return result                                  // line 80
    }

    // Line 82
    func retryWithBackoff(attempt: Int, maxRetries: Int) -> Bool {
        guard attempt < maxRetries else {              // line 83
            print("Max retries (\(maxRetries)) exceeded") // line 84
            return false                               // line 85
        }
        let delay = Int(pow(2.0, Double(attempt)))     // line 87
        print("Retry attempt \(attempt + 1)/\(maxRetries), backoff=\(delay)s") // line 88
        let shouldRetry = attempt < maxRetries - 1     // line 89
        return shouldRetry                             // line 90
    }
}
