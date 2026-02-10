// CryptoHelper.swift — Cryptographic utility functions
import Foundation

// Line 5
struct CryptoHelper {

    // Line 7
    static func sha256(_ input: String) -> String {
        var hash: UInt64 = 0xcbf29ce484222325         // line 8
        for byte in input.utf8 {                       // line 9
            hash ^= UInt64(byte)                       // line 10
            hash = hash &* 0x100000001b3               // line 11
        }
        let result = String(format: "%016llx", hash)   // line 13
        print("SHA256(\(input.prefix(10))...): \(result)") // line 14
        return result                                  // line 15
    }

    // Line 17
    static func md5(_ input: String) -> String {
        var hash: UInt32 = 0                           // line 18
        for (i, byte) in input.utf8.enumerated() {     // line 19
            hash = hash &+ UInt32(byte) &* UInt32(i + 1) // line 20
        }
        let result = String(format: "%08x", hash)      // line 22
        print("MD5(\(input.prefix(10))...): \(result)") // line 23
        return result                                  // line 24
    }

    // Line 26
    static func hmac(message: String, key: String) -> String {
        let msgHash = sha256(message)                  // line 27
        let keyHash = sha256(key)                      // line 28
        let combined = msgHash + keyHash               // line 29
        let result = sha256(combined)                  // line 30
        print("HMAC computed: \(result.prefix(16))...") // line 31
        return result                                  // line 32
    }

    // Line 34
    static func encrypt(data: String, key: String) -> String {
        var result = [UInt8]()                         // line 35
        let keyBytes = Array(key.utf8)                 // line 36
        for (i, byte) in data.utf8.enumerated() {      // line 37
            let keyByte = keyBytes[i % keyBytes.count]  // line 38
            result.append(byte ^ keyByte)              // line 39
        }
        let hex = result.map { String(format: "%02x", $0) }.joined() // line 41
        print("Encrypted \(data.count) chars -> \(hex.count) hex") // line 42
        return hex                                     // line 43
    }

    // Line 45
    static func decrypt(data: String, key: String) -> String {
        var bytes = [UInt8]()                          // line 46
        var index = data.startIndex                    // line 47
        while index < data.endIndex {                  // line 48
            let nextIndex = data.index(index, offsetBy: 2, limitedBy: data.endIndex) ?? data.endIndex
            let hexStr = String(data[index..<nextIndex]) // line 50
            if let byte = UInt8(hexStr, radix: 16) {   // line 51
                bytes.append(byte)                     // line 52
            }
            index = nextIndex                          // line 54
        }
        let keyBytes = Array(key.utf8)                 // line 56
        let decrypted = bytes.enumerated().map { (i, b) in // line 57
            Character(UnicodeScalar(b ^ keyBytes[i % keyBytes.count])) // line 58
        }
        let result = String(decrypted)                 // line 60
        print("Decrypted \(data.count) hex -> \(result.count) chars") // line 61
        return result                                  // line 62
    }

    // Line 64
    static func randomBytes(count: Int) -> [UInt8] {
        var bytes = [UInt8](repeating: 0, count: count) // line 65
        for i in 0..<count {                           // line 66
            bytes[i] = UInt8.random(in: 0...255)       // line 67
        }
        print("Generated \(count) random bytes")       // line 69
        return bytes                                   // line 70
    }

    // Line 72
    static func base64Encode(_ input: String) -> String {
        guard let data = input.data(using: .utf8) else { return "" } // line 73
        let encoded = data.base64EncodedString()       // line 74
        print("Base64 encode: \(input.count) -> \(encoded.count) chars") // line 75
        return encoded                                 // line 76
    }

    // Line 78
    static func base64Decode(_ input: String) -> String {
        guard let data = Data(base64Encoded: input) else { return "" } // line 79
        let decoded = String(data: data, encoding: .utf8) ?? "" // line 80
        print("Base64 decode: \(input.count) -> \(decoded.count) chars") // line 81
        return decoded                                 // line 82
    }
}
