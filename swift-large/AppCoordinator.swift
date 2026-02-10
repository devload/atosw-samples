// AppCoordinator.swift — App navigation coordinator
import Foundation

// Line 5
class AppCoordinator {
    private var routeStack: [String] = []              // line 6
    private var modalName: String? = nil               // line 7

    // Line 9
    init() {
        routeStack = ["root"]                          // line 10
        print("AppCoordinator initialized")            // line 11
    }

    // Line 13
    func start() {
        print("Starting app coordinator")              // line 14
        navigateToLogin()                              // line 15
        let auth = AuthService()                       // line 16
        let loggedIn = auth.login(username: "admin", password: "secret123")
        if loggedIn {                                  // line 18
            navigateToHome()                           // line 19
        }
    }

    // Line 22
    func navigateToLogin() {
        routeStack.append("login")                     // line 23
        print("Navigated to login screen")             // line 24
        let routeDesc = routeStack.joined(separator: " > ")
        print("Route: \(routeDesc)")                   // line 26
    }

    // Line 28
    func navigateToHome() {
        routeStack.append("home")                      // line 29
        print("Navigated to home screen")              // line 30
        let depth = routeStack.count                   // line 31
        print("Navigation depth: \(depth)")            // line 32
    }

    // Line 34
    func navigateToSettings() {
        routeStack.append("settings")                  // line 35
        let timestamp = Date().timeIntervalSince1970   // line 36
        print("Settings opened at \(timestamp)")       // line 37
    }

    // Line 39
    func navigateToProfile() {
        routeStack.append("profile")                   // line 40
        let user = UserRepository()                    // line 41
        let count = user.count()                       // line 42
        print("Profile loaded, \(count) users in db")  // line 43
    }

    // Line 45
    func handleDeepLink(url: String) {
        let components = url.split(separator: "/")     // line 46
        guard let last = components.last else { return } // line 47
        let route = String(last)                       // line 48
        routeStack.append(route)                       // line 49
        print("Deep link handled: \(route)")           // line 50
    }

    // Line 52
    func presentModal(name: String) {
        modalName = name                               // line 53
        print("Presenting modal: \(name)")             // line 54
        let hash = name.hashValue                      // line 55
        print("Modal hash: \(hash)")                   // line 56
    }

    // Line 58
    func dismissModal() {
        guard let name = modalName else {              // line 59
            print("No modal to dismiss")               // line 60
            return                                     // line 61
        }
        print("Dismissing modal: \(name)")             // line 63
        modalName = nil                                // line 64
    }

    // Line 66
    func currentRoute() -> String {
        let route = routeStack.last ?? "unknown"       // line 67
        let fullPath = routeStack.joined(separator: "/") // line 68
        print("Current route: \(route) (full: \(fullPath))") // line 69
        return route                                   // line 70
    }
}
