import Foundation

class UserPreferences: ObservableObject {
    static let shared = UserPreferences()
    
    private let defaults = UserDefaults.standard
    
    enum Keys {
        static let user = "user"
        static let theme = "theme"
        static let settings = "settings"
        static let isAuthenticated = "isAuthenticated"
        static let isProfileComplete = "isProfileComplete"
        static let isOnboardingCompleted = "isOnboardingCompleted"
    }
    
    var isAuthenticated: Bool {
        set { defaults.setValue(newValue, forKey: Keys.isAuthenticated) }
        get { return defaults.bool(forKey: Keys.isAuthenticated) }
    }
    
    var isProfileComplete: Bool {
        set { defaults.setValue(newValue, forKey: Keys.isProfileComplete) }
        get { return defaults.bool(forKey: Keys.isProfileComplete) }
    }
    
    var isOnboardingCompleted: Bool {
        set { defaults.setValue(newValue, forKey: Keys.isOnboardingCompleted) }
        get { return defaults.bool(forKey: Keys.isOnboardingCompleted) }
    }
    
    var isConsultantTheme: Bool {
        get { return defaults.string(forKey: Keys.theme) == Constants.CONSULTANT_TYPE }
    }
    
    var isCustomerTheme: Bool {
        get { return defaults.string(forKey: Keys.theme) == Constants.CUSTOMER_TYPE }
    }
    
    func saveUser(user: User) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(user) {
            defaults.set(encoded, forKey: Keys.user)
            defaults.synchronize()
        }
    }
    
    func getUser() -> User? {
        if let savedUser = defaults.object(forKey: Keys.user) as? Data {
            let decoder = JSONDecoder()
            if let loadedUser = try? decoder.decode(User.self, from: savedUser) {
                return loadedUser
            }
        }
        return nil
    }
    
    func forgetUser() {
        defaults.removeObject(forKey: Keys.user)
    }
    
    func setTheme(theme: String) {
        defaults.set(theme, forKey: Keys.theme)
        defaults.synchronize()
    }
    
    func getTheme() -> String {
        if let savedTheme = defaults.string(forKey: Keys.theme) {
            return savedTheme
        }
        return Constants.CUSTOMER_TYPE
    }
    
    func getSettings() -> Settings? {
        if let savedSettings = defaults.object(forKey: Keys.settings) as? Data {
            let decoder = JSONDecoder()
            if let loadedSettings = try? decoder.decode(Settings.self, from: savedSettings) {
                return loadedSettings
            }
        }
        return nil
    }
    
    func saveSettings(settings: Settings) {
        let encoder = JSONEncoder()
        if let encoded = try? encoder.encode(settings) {
            defaults.set(encoded, forKey: Keys.settings)
            defaults.synchronize()
        }
    }
    
    func getStringUserType() -> String {
        return self.isCustomerTheme ? "customer" : "consultant"
    }
}
