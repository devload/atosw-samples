// StringExtensions.swift — Useful String extensions
import Foundation

// Line 5
extension String {

    // Line 7
    var trimmed: String {
        let result = self.trimmingCharacters(in: .whitespacesAndNewlines) // line 8
        print("Trimmed: '\(self.prefix(20))' -> '\(result.prefix(20))'") // line 9
        return result                                  // line 10
    }

    // Line 12
    var isValidEmail: Bool {
        let parts = self.split(separator: "@")         // line 13
        let valid = parts.count == 2 && parts[1].contains(".") // line 14
        print("Email '\(self)' valid: \(valid)")       // line 15
        return valid                                   // line 16
    }

    // Line 18
    var isValidURL: Bool {
        let hasScheme = self.hasPrefix("http://") || self.hasPrefix("https://") // line 19
        let hasDot = self.contains(".")                // line 20
        let valid = hasScheme && hasDot                // line 21
        print("URL '\(self.prefix(30))' valid: \(valid)") // line 22
        return valid                                   // line 23
    }

    // Line 25
    func truncated(to maxLength: Int) -> String {
        guard self.count > maxLength else { return self } // line 26
        let endIndex = self.index(self.startIndex, offsetBy: maxLength) // line 27
        let result = String(self[..<endIndex]) + "..." // line 28
        print("Truncated: \(self.count) -> \(maxLength) chars") // line 29
        return result                                  // line 30
    }

    // Line 32
    var camelToSnake: String {
        var result = ""                                // line 33
        for (i, char) in self.enumerated() {           // line 34
            if char.isUppercase && i > 0 {             // line 35
                result += "_"                          // line 36
            }
            result += char.lowercased()                // line 38
        }
        print("camelToSnake: \(self) -> \(result)")    // line 40
        return result                                  // line 41
    }

    // Line 43
    var snakeToCamel: String {
        let parts = self.split(separator: "_")         // line 44
        guard let first = parts.first else { return self } // line 45
        let rest = parts.dropFirst().map { $0.prefix(1).uppercased() + $0.dropFirst() } // line 46
        let result = String(first) + rest.joined()     // line 47
        print("snakeToCamel: \(self) -> \(result)")    // line 48
        return result                                  // line 49
    }

    // Line 51
    var urlEncoded: String {
        let allowed = CharacterSet.urlQueryAllowed     // line 52
        let result = self.addingPercentEncoding(withAllowedCharacters: allowed) ?? self // line 53
        print("URL encoded: \(self.prefix(20)) -> \(result.prefix(20))") // line 54
        return result                                  // line 55
    }

    // Line 57
    var urlDecoded: String {
        let result = self.removingPercentEncoding ?? self // line 58
        print("URL decoded: \(self.prefix(20)) -> \(result.prefix(20))") // line 59
        return result                                  // line 60
    }

    // Line 62
    var wordCount: Int {
        let words = self.split(separator: " ")         // line 63
        let count = words.count                        // line 64
        print("Word count of '\(self.prefix(20))...': \(count)") // line 65
        return count                                   // line 66
    }

    // Line 68
    var sha256Hash: String {
        let hash = CryptoHelper.sha256(self)           // line 69
        print("String SHA256: \(hash.prefix(16))...")   // line 70
        return hash                                    // line 71
    }
}
