import Foundation

@MainActor
class NotificationSettingsViewModel: ObservableObject {
    @Published var settings: [NotificationSetting] = []
    @Published var isFetching: Bool = false
    
    func fetchSettings() async {
        isFetching = true
        defer { isFetching = false }
        do {
            let res = try await NotificationService.settings()
            settings = res.data
        } catch {
            print(error)
        }
    }
    
    func updateSetting(_ index: Int, firebase: Bool) async {
        settings[index].firebase = firebase
        
        await saveSettings()
    }
    
    func saveSettings() async {
        do {
            try await NotificationService.updateSettings(settings: settings)
        } catch {
            print(error)
        }
    }
}
