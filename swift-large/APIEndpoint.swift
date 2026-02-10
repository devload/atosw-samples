// APIEndpoint.swift — API endpoint definitions
import Foundation

// Line 5
enum APIEndpoint {
    case users                                         // line 6
    case sessions                                      // line 7
    case crashes                                       // line 8
    case analytics                                     // line 9
    case config                                        // line 10

    // Line 12
    var path: String {
        switch self {                                  // line 13
        case .users: return "/api/v1/users"            // line 14
        case .sessions: return "/api/v1/sessions"      // line 15
        case .crashes: return "/api/v1/crashes"        // line 16
        case .analytics: return "/api/v1/analytics"    // line 17
        case .config: return "/api/v1/config"          // line 18
        }
    }

    // Line 21
    var method: String {
        switch self {                                  // line 22
        case .users, .sessions: return "GET"           // line 23
        case .crashes: return "POST"                   // line 24
        case .analytics: return "POST"                 // line 25
        case .config: return "GET"                     // line 26
        }
    }

    // Line 29
    var requiresAuth: Bool {
        switch self {                                  // line 30
        case .config: return false                     // line 31
        default: return true                           // line 32
        }
    }
}

// Line 36
extension APIEndpoint: CustomStringConvertible {
    // Line 38
    var baseURL: String {
        return "https://api.example.com"               // line 39
    }

    // Line 41
    var fullURL: String {
        let url = "\(baseURL)\(path)"                  // line 42
        print("Full URL: \(url)")                      // line 43
        return url                                     // line 44
    }

    // Line 46
    func withQueryParams(_ params: [String: String]) -> String {
        var url = fullURL                              // line 47
        if !params.isEmpty {                           // line 48
            let queryItems = params.map { "\($0.key)=\($0.value)" } // line 49
            let queryString = queryItems.joined(separator: "&") // line 50
            url += "?\(queryString)"                   // line 51
        }
        print("URL with params: \(url)")              // line 53
        return url                                     // line 54
    }

    // Line 56
    func withPathComponent(_ component: String) -> String {
        let url = "\(fullURL)/\(component)"            // line 57
        let length = url.count                         // line 58
        print("URL with component: \(url) (len=\(length))") // line 59
        return url                                     // line 60
    }

    // Line 62
    var description: String {
        let authStr = requiresAuth ? "auth" : "public" // line 63
        let desc = "[\(method)] \(path) (\(authStr))"  // line 64
        return desc                                    // line 65
    }
}
