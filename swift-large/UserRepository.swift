// UserRepository.swift — User data repository
import Foundation

// Line 5
class UserRepository {
    private var users: [String: [String: String]] = [:] // line 6
    private var nextId: Int = 1                        // line 7

    // Line 9
    init() {
        users["1"] = ["id": "1", "name": "Admin", "email": "admin@test.com"] // line 10
        users["2"] = ["id": "2", "name": "User", "email": "user@test.com"]   // line 11
        nextId = 3                                     // line 12
        print("UserRepository initialized with \(users.count) users") // line 13
    }

    // Line 15
    func findById(_ id: String) -> [String: String]? {
        let user = users[id]                           // line 16
        if let u = user {                              // line 17
            print("Found user: \(u["name"] ?? "unknown")") // line 18
        } else {                                       // line 19
            print("User not found: \(id)")             // line 20
        }
        return user                                    // line 22
    }

    // Line 24
    func findByEmail(_ email: String) -> [String: String]? {
        let result = users.values.first { record in    // line 25
            record["email"] == email                   // line 26
        }
        let found = result != nil                      // line 28
        print("Email search '\(email)': found=\(found)") // line 29
        return result                                  // line 30
    }

    // Line 32
    func save(_ record: [String: String]) -> String {
        let id = record["id"] ?? String(nextId)        // line 33
        var mutable = record                           // line 34
        mutable["id"] = id                             // line 35
        users[id] = mutable                            // line 36
        if record["id"] == nil { nextId += 1 }         // line 37
        print("Saved user: \(id)")                     // line 38
        return id                                      // line 39
    }

    // Line 41
    func delete(_ id: String) -> Bool {
        guard users[id] != nil else {                  // line 42
            print("Cannot delete: user \(id) not found") // line 43
            return false                               // line 44
        }
        users.removeValue(forKey: id)                  // line 46
        print("Deleted user: \(id)")                   // line 47
        return true                                    // line 48
    }

    // Line 50
    func listAll() -> [[String: String]] {
        let all = Array(users.values)                  // line 51
        let names = all.compactMap { $0["name"] }      // line 52
        print("All users: \(names.joined(separator: ", "))") // line 53
        return all                                     // line 54
    }

    // Line 56
    func count() -> Int {
        let total = users.count                        // line 57
        print("Total users: \(total)")                 // line 58
        return total                                   // line 59
    }

    // Line 61
    func search(query: String) -> [[String: String]] {
        let lowered = query.lowercased()               // line 62
        let results = users.values.filter { record in  // line 63
            let name = record["name"]?.lowercased() ?? "" // line 64
            let email = record["email"]?.lowercased() ?? "" // line 65
            return name.contains(lowered) || email.contains(lowered) // line 66
        }
        print("Search '\(query)': \(results.count) results") // line 68
        return results                                 // line 69
    }
}
