// main.swift — Entry point for large Swift test app
import Foundation

// Line 4
let coordinator = AppCoordinator()
coordinator.start()
coordinator.navigateToSettings()
coordinator.navigateToProfile()
coordinator.handleDeepLink(url: "app://home/dashboard")
coordinator.presentModal(name: "settings-modal")
coordinator.dismissModal()
let route = coordinator.currentRoute()
print("Final route: \(route)")

// Line 14
let auth = AuthService()
_ = auth.login(username: "testuser", password: "Passw0rd")
auth.refreshToken()
let isAuth = auth.isAuthenticated()
let user = auth.currentUser()
print("Auth: \(isAuth), user: \(user ?? "none")")
auth.logout()

// Line 21
let userRepo = UserRepository()
_ = userRepo.findById("1")
_ = userRepo.findByEmail("admin@test.com")
let newId = userRepo.save(["name": "New User", "email": "new@test.com"])
print("New user id: \(newId)")
_ = userRepo.listAll()
_ = userRepo.count()
_ = userRepo.search(query: "admin")
_ = userRepo.delete("2")

// Line 31
let network = NetworkManager(baseURL: "https://api.example.com")
_ = network.get(endpoint: "users")
_ = network.post(endpoint: "sessions", body: ["token": "abc123"])
_ = network.put(endpoint: "users/1", body: ["name": "Updated"])
_ = network.delete(endpoint: "sessions/old")
_ = network.upload(data: "test payload".data(using: .utf8)!, to: "uploads")
_ = network.download(from: "files/report.pdf")
network.setHeader(key: "Authorization", value: "Bearer tok123")
network.setTimeout(60)
_ = network.retryWithBackoff(attempt: 0, maxRetries: 3)

// Line 42
let endpoint = APIEndpoint.crashes
print("Endpoint: \(endpoint)")
let fullURL = endpoint.fullURL
let withParams = endpoint.withQueryParams(["page": "1", "limit": "50"])
let withPath = endpoint.withPathComponent("latest")
print("URL: \(fullURL), params: \(withParams), path: \(withPath)")

// Line 49
let cache = CacheService(maxSize: 100)
cache.set(key: "user_1", value: "John Doe")
cache.set(key: "user_2", value: "Jane Smith")
_ = cache.get(key: "user_1")
_ = cache.contains(key: "user_3")
_ = cache.currentSize()
cache.remove(key: "user_2")
cache.clear()

// Line 57
let db = DatabaseService(path: "/tmp/test.db")
db.open()
_ = db.execute(query: "CREATE TABLE users (id TEXT, name TEXT)")
_ = db.insert(table: "users", record: ["id": "1", "name": "Alice"])
_ = db.insert(table: "users", record: ["id": "2", "name": "Bob"])
_ = db.update(table: "users", record: ["id": "1", "name": "Alice Updated"])
_ = db.fetchAll(table: "users")
_ = db.count(table: "users")
_ = db.delete(table: "users", id: "2")
db.vacuum()
db.close()

// Line 68
let tracker = CrashTracker()
tracker.install()
tracker.captureException(name: "NSInvalidArgument", reason: "Unrecognized selector")
tracker.captureStackTrace()
tracker.setUserIdentifier("user-42")
let report = tracker.generateReport()
_ = tracker.sendReport(report)
_ = tracker.isInstalled

// Line 77
let analytics = AnalyticsEngine(apiKey: "ak_test_1234567890")
analytics.identify(userId: "user-42")
analytics.track(event: "app_launch")
analytics.track(event: "button_tap", properties: ["button": "login", "screen": "home"])
analytics.trackScreen("dashboard")
_ = analytics.pendingEventCount()
analytics.flush()
analytics.reset()

// Line 86
let pipeline = ImagePipeline(cacheDirectory: "/tmp/images")
pipeline.load(url: "https://img.example.com/avatar.png") { data in
    print("Loaded: \(data?.count ?? 0) bytes")
}
pipeline.prefetch(urls: ["https://img.example.com/bg.png", "https://img.example.com/logo.png"])
_ = pipeline.cacheSize()
pipeline.cancel(url: "https://img.example.com/unused.png")
pipeline.clearCache()

// Line 95
let encrypted = CryptoHelper.encrypt(data: "Hello World", key: "secretkey")
let decrypted = CryptoHelper.decrypt(data: encrypted, key: "secretkey")
print("Crypto: \(decrypted)")
_ = CryptoHelper.sha256("test input")
_ = CryptoHelper.md5("test input")
_ = CryptoHelper.hmac(message: "hello", key: "world")
_ = CryptoHelper.randomBytes(count: 16)
let encoded = CryptoHelper.base64Encode("Swift Test App")
_ = CryptoHelper.base64Decode(encoded)

// Line 105
let testStr = "  Hello World  "
_ = testStr.trimmed
_ = "user@test.com".isValidEmail
_ = "https://example.com".isValidURL
_ = "A very long string that needs truncation".truncated(to: 10)
_ = "myVariableName".camelToSnake
_ = "my_variable_name".snakeToCamel
_ = "hello world test".urlEncoded
_ = "hello%20world".urlDecoded
_ = "The quick brown fox jumps".wordCount
_ = "hashme".sha256Hash

// Line 116
let now = Date()
_ = now.iso8601String
_ = now.relativeString
_ = now.formatted(style: "short")
_ = now.daysBetween(Date(timeIntervalSinceNow: -86400 * 7))
_ = now.isToday
_ = now.startOfDay

// Line 123
let logger = Logger(subsystem: "com.test.app")
logger.debug("Debug message")
logger.info("Info message")
logger.warning("Warning message")
logger.error("Error message")
logger.setLevel(2)

// Line 130
let keychain = KeychainWrapper(service: "com.test.app")
_ = keychain.set(value: "secret-token", forKey: "auth_token")
_ = keychain.get(key: "auth_token")
_ = keychain.contains(key: "auth_token")
_ = keychain.delete(key: "auth_token")
keychain.clearAll()

print("Large Swift test app completed successfully")
