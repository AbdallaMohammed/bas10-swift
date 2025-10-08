import SwiftUI
import SwiftUIRouter

struct SettingsListView: View {
    let authenticationManager: AuthenticationManager

    @EnvironmentObject var navigator: Navigator
    
    var hasCompletedProfile: Bool {
        authenticationManager.user?.completed_profile == true
    }
    
    var body: some View {
        ListView {
            SettingsListRowView(
                title: "الملف الشخصي",
                iconName: "icon_user_circle_fill",
                destination: hasCompletedProfile ? "/edit_profile" : "/complete-profile"
            )
            
            SettingsListRowView(
                title: "عضويتي",
                iconName: "icon_crown_fill",
                destination: hasCompletedProfile ? "/membership" : "/complete-profile"
            )
            
            SettingsListRowView(
                title: "إعدادات الإشعارات",
                iconName: "icon_bell_fill",
                destination: hasCompletedProfile ? "/notifications_settings" : "/complete-profile"
            )
            
            SettingsListRowView(
                title: "الشروط والأحكام",
                iconName: "icon_siren_fill",
                destination: "/terms"
            )
            
            SettingsListRowView(
                title: "سياسة الخصوصية",
                iconName: "icon_lock_fill",
                destination: "/privacy"
            )
            
            SettingsListRowView(
                title: "الدعم والمساعدة",
                iconName: "icon_question_fill",
                destination: "/help"
            )
            
            SettingsListRowView(
                title: "عن بستن",
                iconName: "icon_info_fill",
                destination: "/about"
            )
        }
    }
}
