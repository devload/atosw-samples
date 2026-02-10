// AuthService.swift — Authentication service
import Foundation

// Line 5
class AuthService {
    private var token: String? = nil                    // line 6
    private var currentUsername: String? = nil          // line 7
    private var authenticated: Bool = false             // line 8

    // Line 10
    init() {
        token = nil                                    // line 11
        print("AuthService initialized")               // line 12
    }

    // Line 14
    func login(username: String, password: String) -> Bool {
        let valid = validateCredentials(user: username, pass: password) // line 15
        guard valid else {                             // line 16
            print("Login failed for \(username)")      // line 17
            return false                               // line 18
        }
        let hashed = hashPassword(password)            // line 20
        token = generateToken(userId: username)        // line 21
        currentUsername = username                      // line 22
        authenticated = true                           // line 23
        print("Login success: \(username), hash=\(hashed)") // line 24
        return true                                    // line 25
    }

    // Line 27
    func logout() {
        guard let user = currentUsername else { return } // line 28
        print("Logging out user: \(user)")             // line 29
        if let t = token {                             // line 30
            revokeToken(t)                             // line 31
        }
        token = nil                                    // line 33
        currentUsername = nil                           // line 34
        authenticated = false                          // line 35
    }

    // Line 37
    func refreshToken() {
        guard let user = currentUsername else { return } // line 38
        let oldToken = token ?? "none"                 // line 39
        token = generateToken(userId: user)            // line 40
        print("Token refreshed: \(oldToken) -> \(token!)") // line 41
    }

    // Line 43
    func isAuthenticated() -> Bool {
        let status = authenticated && token != nil     // line 44
        print("Auth status: \(status)")                // line 45
        return status                                  // line 46
    }

    // Line 48
    func currentUser() -> String? {
        if let user = currentUsername {                 // line 49
            print("Current user: \(user)")             // line 50
            return user                                // line 51
        }
        print("No user logged in")                    // line 53
        return nil                                     // line 54
    }

    // Line 56
    func validateCredentials(user: String, pass: String) -> Bool {
        let userOk = user.count >= 3                   // line 57
        let passOk = pass.count >= 6                   // line 58
        let hasUppercase = pass.rangeOfCharacter(from: .uppercaseLetters) != nil // line 59
        let result = userOk && passOk                  // line 60
        print("Credentials valid=\(result), hasUpper=\(hasUppercase)") // line 61
        return result                                  // line 62
    }

    // Line 64
    func hashPassword(_ password: String) -> String {
        var hash: UInt64 = 5381                        // line 65
        for char in password.utf8 {                    // line 66
            hash = ((hash << 5) &+ hash) &+ UInt64(char) // line 67
        }
        let hexHash = String(format: "%016llx", hash)  // line 69
        return hexHash                                 // line 70
    }

    // Line 72
    func generateToken(userId: String) -> String {
        let timestamp = Int(Date().timeIntervalSince1970) // line 73
        let random = Int.random(in: 1000...9999)       // line 74
        let token = "\(userId)-\(timestamp)-\(random)" // line 75
        print("Generated token: \(token)")             // line 76
        return token                                   // line 77
    }

    // Line 79
    func revokeToken(_ token: String) {
        let parts = token.split(separator: "-")        // line 80
        let partCount = parts.count                    // line 81
        print("Revoking token with \(partCount) parts") // line 82
        print("Token \(token) revoked")                // line 83
    }
}
