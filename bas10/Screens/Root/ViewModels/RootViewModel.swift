import Foundation

@MainActor
class RootViewModel: ObservableObject {
    @Published var isAppStartCompleted: Bool = false
    @Published var isUserDetailsFilled: Bool = UserPreferences.shared.isProfileComplete
    @Published private(set) var isOnboardingCompleted: Bool = UserPreferences.shared.isOnboardingCompleted
    
    func skipOnboarding() {
        UserPreferences.shared.isOnboardingCompleted = true
        isOnboardingCompleted = true
    }

    func start() async throws {
        guard !isAppStartCompleted else { return }

        Task {
            await fetchSettings()
            await fetchProfile()

            self.isAppStartCompleted = true
        }
    }

    func fetchProfile() async {
        do {
            let res = try await UserService.profile()

            if KeyChainStorage.shared.getAuthToken() != nil {
                AuthenticationManager.shared.login(user: res.data, token: KeyChainStorage.shared.getAuthToken() ?? "")
                AuthenticationManager.shared.setOnlineMinutes(res.data.online_until_minutes ?? 0)
                
                isUserDetailsFilled = res.data.completed_profile
            }
        } catch {
            print(error)
        }
    }

    func fetchSettings() async {
        do {
            let res = try await SettingsService.get()

            if KeyChainStorage.shared.getAuthToken() != nil {
                UserPreferences.shared.saveSettings(settings: res)
            }

            PusherHelper.initialize(apiKey: res.pusher.app_key, cluster: res.pusher.options.cluster)
            
            RootState.shared.latestVersion = res.app.latest_version
            RootState.shared.whatsappHelpNumber = res.app.whatsapp
            
            RootState.shared.smsAuthEnabled = res.auth.sms
        } catch {
            print(error)
        }
    }
}
