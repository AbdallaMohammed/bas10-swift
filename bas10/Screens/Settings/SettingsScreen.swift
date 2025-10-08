import SwiftUI
import SwiftUIRouter

struct SettingsScreen: View {
    @EnvironmentObject var navigator: Navigator

    @ObservedObject private var authenticationManager = AuthenticationManager.shared

    @State private var isConsultantTheme = UserPreferences.shared.isConsultantTheme
    @State private var showThemeConfirmation = false

    var avatarView: some View {
        AvatarView(
            url: authenticationManager.user?.avatar,
            placeholder: Image(systemName: "person.circle.fill"),
            size: 120,
            bgColor: colorBasedOnTheme()
        )
    }

    var consultantAvatarView: some View {
        HStack(alignment: .center, spacing: 24) {
            if let user = authenticationManager.user {
                SettingsShareSheetButton(user: user)
            }

            avatarView

            RoundedSettingsIcon(iconName: "icon_eye_fill", action: {
                navigator.navigate("/consultants/"+authenticationManager.getProfileIdString())
            })
        }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 32) {
                VStack(spacing: 16) {
                    if isConsultantTheme {
                        consultantAvatarView
                    } else {
                        avatarView
                    }

                    Text(authenticationManager.user?.name ?? "")
                        .font(.alexandria16)

                    if authenticationManager.user?.type == Constants.CONSULTANT_TYPE {
                        ThemeToggle(isConsultantTheme: $isConsultantTheme)
                            .onChange(of: isConsultantTheme) { newValue in
                                if UserPreferences.shared.isConsultantTheme != isConsultantTheme {
                                    showThemeConfirmation = true
                                }
                            }
                    }
                }

                VStack(alignment: .leading, spacing: 16) {
                    SettingsListView(authenticationManager: authenticationManager)

                    Button("تسجيل الخروج") {
                        Task {
                            try await authenticationManager.logout(request: true)
                            navigator.clear()
                            navigator.navigate("/home/consultants")
                        }
                    }
                    .font(.alexandria14)
                    .foregroundColor(.mainRed)
                    .padding(.leading, 16)
                }
            }
            .padding(.vertical, 32)
            .padding(.horizontal, 16)
        }
        .withNavigationHeader(text: "الملف الشخصي")
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .onAppear {
            if authenticationManager.user == nil {
                navigator.navigate("/auth")
            }
        }
        .confirmationDialog("هل أنت متأكد أنك تريد التبديل؟", isPresented: $showThemeConfirmation) {
            Button("تأكيد", role: .destructive) {
                UserPreferences.shared.setTheme(theme: isConsultantTheme ? Constants.CONSULTANT_TYPE : Constants.CUSTOMER_TYPE)

                navigator.clear()
                navigator.navigate(isConsultantTheme ? "/home/projects" : "/home/consultants")
            }
            Button("إلغاء", role: .cancel) {
                isConsultantTheme = UserPreferences.shared.isConsultantTheme
            }
        } message: {
            Text("سيتم تبديل الواجهات مع بعض الإعدادات والخيارات التي تظهر")
                .font(.alexandria14)
        }
    }
}
