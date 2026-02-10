// DateExtensions.swift — Useful Date extensions
import Foundation

// Line 5
extension Date {

    // Line 7
    var iso8601String: String {
        let formatter = DateFormatter()                // line 8
        formatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ssZ" // line 9
        let result = formatter.string(from: self)      // line 10
        print("ISO8601: \(result)")                    // line 11
        return result                                  // line 12
    }

    // Line 14
    var relativeString: String {
        let now = Date()                               // line 15
        let interval = now.timeIntervalSince(self)     // line 16
        let seconds = Int(interval)                    // line 17
        if seconds < 60 {                              // line 18
            return "\(seconds) seconds ago"            // line 19
        } else if seconds < 3600 {                     // line 20
            return "\(seconds / 60) minutes ago"       // line 21
        } else if seconds < 86400 {                    // line 22
            return "\(seconds / 3600) hours ago"       // line 23
        } else {                                       // line 24
            return "\(seconds / 86400) days ago"       // line 25
        }
    }

    // Line 28
    func formatted(style: String) -> String {
        let formatter = DateFormatter()                // line 29
        switch style {                                 // line 30
        case "short":                                  // line 31
            formatter.dateStyle = .short               // line 32
        case "medium":                                 // line 33
            formatter.dateStyle = .medium              // line 34
        case "long":                                   // line 35
            formatter.dateStyle = .long                // line 36
        default:                                       // line 37
            formatter.dateFormat = "yyyy-MM-dd"        // line 38
        }
        let result = formatter.string(from: self)      // line 40
        print("Formatted(\(style)): \(result)")        // line 41
        return result                                  // line 42
    }

    // Line 44
    func daysBetween(_ other: Date) -> Int {
        let interval = abs(self.timeIntervalSince(other)) // line 45
        let days = Int(interval / 86400)               // line 46
        print("Days between: \(days)")                 // line 47
        return days                                    // line 48
    }

    // Line 50
    var isToday: Bool {
        let calendar = Calendar.current                // line 51
        let result = calendar.isDateInToday(self)      // line 52
        print("Is today: \(result)")                   // line 53
        return result                                  // line 54
    }

    // Line 56
    var startOfDay: Date {
        let calendar = Calendar.current                // line 57
        let start = calendar.startOfDay(for: self)     // line 58
        print("Start of day: \(start.timeIntervalSince1970)") // line 59
        return start                                   // line 60
    }
}
