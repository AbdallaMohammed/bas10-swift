import SwiftUI

struct NotificationSettingsScreen: View {
    @ObservedObject private var notificationSettingsViewModel = NotificationSettingsViewModel()
    
    var body: some View {
        ListView(spacing: 24) {
            ForEach(notificationSettingsViewModel.settings.indices, id: \.self) { index in
                NotificationSettingItem(
                    name: notificationSettingsViewModel.settings[index].name,
                    isOn: Binding(
                        get: { notificationSettingsViewModel.settings[index].firebase },
                        set: { newValue in
                            Task {
                                await notificationSettingsViewModel.updateSetting(index, firebase: newValue)
                            }
                        }
                    )
                )
            }
        }
        .if(notificationSettingsViewModel.isFetching) { _ in
            ProgressView()
        }
        .padding(16)
        .withNavigationHeader(text: "إعدادات الإشعارات")
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .onAppear {
            Task {
                await notificationSettingsViewModel.fetchSettings()
            }
        }
    }
}

#Preview {
    NotificationSettingsScreen()
}
