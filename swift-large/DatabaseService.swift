// DatabaseService.swift — Simple database service
import Foundation

// Line 5
class DatabaseService {
    private var tables: [String: [[String: String]]] = [:] // line 6
    private var dbPath: String                         // line 7
    private var isOpen: Bool = false                   // line 8

    // Line 10
    init(path: String) {
        self.dbPath = path                             // line 11
        print("DatabaseService created: \(path)")      // line 12
    }

    // Line 14
    func open() {
        guard !isOpen else {                           // line 15
            print("Database already open")             // line 16
            return                                     // line 17
        }
        isOpen = true                                  // line 19
        tables = [:]                                   // line 20
        print("Database opened: \(dbPath)")            // line 21
    }

    // Line 23
    func close() {
        guard isOpen else {                            // line 24
            print("Database not open")                 // line 25
            return                                     // line 26
        }
        let tableCount = tables.count                  // line 28
        isOpen = false                                 // line 29
        print("Database closed, had \(tableCount) tables") // line 30
    }

    // Line 32
    func execute(query: String) -> Bool {
        guard isOpen else {                            // line 33
            print("Error: database not open")          // line 34
            return false                               // line 35
        }
        let words = query.split(separator: " ")        // line 37
        let operation = words.first.map(String.init) ?? "unknown" // line 38
        print("Executing \(operation): \(query)")      // line 39
        return true                                    // line 40
    }

    // Line 42
    func insert(table: String, record: [String: String]) -> Bool {
        guard isOpen else { return false }             // line 43
        if tables[table] == nil {                      // line 44
            tables[table] = []                         // line 45
        }
        tables[table]?.append(record)                  // line 47
        let count = tables[table]?.count ?? 0          // line 48
        print("Inserted into \(table), total rows: \(count)") // line 49
        return true                                    // line 50
    }

    // Line 52
    func delete(table: String, id: String) -> Bool {
        guard isOpen else { return false }             // line 53
        guard var rows = tables[table] else {          // line 54
            print("Table \(table) not found")          // line 55
            return false                               // line 56
        }
        let before = rows.count                        // line 58
        rows.removeAll { $0["id"] == id }              // line 59
        tables[table] = rows                           // line 60
        let removed = before - rows.count              // line 61
        print("Deleted \(removed) rows from \(table)") // line 62
        return removed > 0                             // line 63
    }

    // Line 65
    func update(table: String, record: [String: String]) -> Bool {
        guard isOpen else { return false }             // line 66
        guard let id = record["id"] else { return false } // line 67
        guard var rows = tables[table] else { return false } // line 68
        if let idx = rows.firstIndex(where: { $0["id"] == id }) { // line 69
            rows[idx] = record                         // line 70
            tables[table] = rows                       // line 71
            print("Updated \(table) row \(id)")        // line 72
            return true                                // line 73
        }
        return false                                   // line 75
    }

    // Line 77
    func fetchAll(table: String) -> [[String: String]] {
        guard isOpen else { return [] }                // line 78
        let rows = tables[table] ?? []                 // line 79
        print("Fetched \(rows.count) rows from \(table)") // line 80
        return rows                                    // line 81
    }

    // Line 83
    func count(table: String) -> Int {
        let rows = tables[table] ?? []                 // line 84
        let total = rows.count                         // line 85
        print("Count(\(table)): \(total)")             // line 86
        return total                                   // line 87
    }

    // Line 89
    func vacuum() {
        guard isOpen else { return }                   // line 90
        var totalReclaimed = 0                         // line 91
        for (name, rows) in tables {                   // line 92
            let before = rows.count                    // line 93
            tables[name] = rows.filter { !$0.isEmpty } // line 94
            totalReclaimed += before - (tables[name]?.count ?? 0) // line 95
        }
        print("Vacuum complete: \(totalReclaimed) empty rows removed") // line 97
    }
}
