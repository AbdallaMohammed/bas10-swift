import Foundation
import FirebaseAuth

enum AuthProviderOptions: String {
    case google = "google.com"
    case apple = "apple.com"
}

@MainActor
class AuthenticationManager: ObservableObject {
    static let shared = AuthenticationManager()

    @Published var isAuthenticated = UserPreferences.shared.isAuthenticated
    @Published var user = UserPreferences.shared.getUser()
    @Published var settings = UserPreferences.shared.getSettings()

    @Published var onlineMinutes: Int = 0
    @Published var unreadNotificationsCount: Int = 0

    private init() {}

    public func login(user: User, token: String) {
        if (KeyChainStorage.shared.setAuthToken(token)) {
            isAuthenticated = true

            UserPreferences.shared.saveUser(user: user)
            UserPreferences.shared.setTheme(theme: user.type)

            UserPreferences.shared.isAuthenticated = isAuthenticated
            UserPreferences.shared.isProfileComplete = user.completed_profile

            RootState.shared.forceUpdate()

            self.user = user

            self.setUnreadNotificationsCount(user.unread_notifications_count ?? 0)

            self.subscribeToNotificationsChannel()
        }
    }

    public func setUser(user: User) {
        self.user = user

        UserPreferences.shared.forgetUser()
        UserPreferences.shared.saveUser(user: user)
        UserPreferences.shared.setTheme(theme: user.type)

        self.setUnreadNotificationsCount(user.unread_notifications_count ?? 0)
    }

    public func logout(request: Bool = false) async throws {
        if request {
            try await UserService.logout()
        }

        KeyChainStorage.shared.deleteAuthToken()
        UserPreferences.shared.forgetUser()
        UserPreferences.shared.setTheme(theme: Constants.CUSTOMER_TYPE)
        UserPreferences.shared.isAuthenticated = false
        UserPreferences.shared.isProfileComplete = false
        
        isAuthenticated = false
        user = nil

        self.unsubscribeFromNotificationsChannel()
    }
    
    public func updateLocalProfile() async throws {
        let response = try await UserService.profile()
        user = response.data
    }

    public func setOnlineMinutes(_ onlineMinutes: Int) {
        self.onlineMinutes = onlineMinutes
    }

    public func setUnreadNotificationsCount(_ count: Int) {
        self.unreadNotificationsCount = count
    }

    private func incrementUnreadNotificationsCount() {
        self.unreadNotificationsCount += 1
    }

    public func subscribeToNotificationsChannel() {
        if let pusherHelper = PusherHelper.shared, let user {
            pusherHelper.subscribe(
                to: "private-App.Models.User.\(user.id)",
                event: "Illuminate\\Notifications\\Events\\BroadcastNotificationCreated",
                eventHandler: {
                    self.incrementUnreadNotificationsCount()
                }
            )
        }
    }

    public func unsubscribeFromNotificationsChannel() {
        if let pusherHelper = PusherHelper.shared, let user {
            pusherHelper.unsubscribe(from: "private-App.Models.User.\(user.id)")
        }
    }

    public func isOnline() -> Bool {
        return self.onlineMinutes > 0
    }

    public func isLoggedIn() -> Bool {
        return isAuthenticated
    }

    public func isProfileCompleted() -> Bool {
        return (user?.completed_profile ?? false)
    }

    public func canAccessAuthorizedView() -> Bool {
        return isLoggedIn() && isProfileCompleted()
    }

    public func getProfileId() -> Int {
        return user?.id ?? 0
    }

    public func getProfileIdString() -> String {
        return String(getProfileId())
    }

    public func getType() -> String {
        return user?.type ?? "customer"
    }
}

extension AuthenticationManager {
    @discardableResult
    func signInWithGoogle(tokens: GoogleSignInResult) async throws -> FirebaseAuthDataResult {
        let credential = GoogleAuthProvider.credential(withIDToken: tokens.idToken, accessToken: tokens.accessToken)
        return try await signIn(credential: credential)
    }

    @discardableResult
    func signInWithApple(tokens: AppleSignInResult) async throws -> FirebaseAuthDataResult {
        let credential = OAuthProvider.appleCredential(
            withIDToken: tokens.token,
            rawNonce: tokens.nonce,
            fullName: tokens.fullName
        )
        return try await signIn(credential: credential)
    }

    func signIn(credential: AuthCredential) async throws -> FirebaseAuthDataResult {
        let authDataDetails = try await Auth.auth().signIn(with: credential)
        return try await FirebaseAuthDataResult(user: authDataDetails.user)
    }
}
