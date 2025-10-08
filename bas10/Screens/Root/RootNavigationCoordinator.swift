import SwiftUI
import SwiftUIRouter
import Toasts

struct RootNavigationCoordinator: View {
    @EnvironmentObject private var navigator: Navigator
    @EnvironmentObject private var coordinator: AppCoordinator

    @ObservedObject private var authenticationManager = AuthenticationManager.shared
    
    private var initialTab: Tab {
        UserPreferences.shared.isCustomerTheme
            ? .home
            : .projects
    }
    
    private var initialRoute: String {
        if authenticationManager.isAuthenticated &&
            authenticationManager.user?.type == "consultant" &&
            authenticationManager.user?.completed_profile == false {
            return "/complete-profile"
        } else {
            return "/home"+initialTab.routePath
        }
    }
    
    var body: some View {
        ZStack {
            SwitchRoutes {
                Route("auth", content: AuthenticationScreen())
                
                Route("code_verification/:type/:token/:phone") { info in
                    CodeVerificationScreen(
                        type: info.parameters["type"]!,
                        token: info.parameters["token"]!,
                        phoneNumber: info.parameters["phone"]!
                    )
                }
                
                Route("home/*", content: MainTabCoordinator())

                Route("complete-profile/*", content: CompleteProfileCoordinator())
                Route("welcome", content: WelcomeScreen())
                
                Route("settings", content: SettingsScreen())
                
                Route("edit_profile", content: EditProfileScreen())
                Route("edit_certificates", content: EditCertificatesScreen())
                Route("edit_experiences", content: EditExperiencesScreen())
                
                Route("membership", content: MembershipScreen())
                
                Route("notifications", content: NotificationsScreen())
                Route("notifications_settings", content: NotificationSettingsScreen())
                
                Route("bookmark", content: BookmarkScreen())
                
                Route("consultants/:id") { info in
                    ConsultantScreen(consultantId: Int(info.parameters["id"]!)!)
                }
                
                Route("customers/:id") { info in
                    CustomerScreen(customerId: Int(info.parameters["id"]!)!)
                }
                
                Route("chat/:id") { info in
                    ChatScreen(userId: Int(info.parameters["id"]!)!)
                }
                
                Route("rating/:id") { info in
                    RatingScreen(projectId: Int(info.parameters["id"]!)!)
                }
                
                Route("terms", content: TermsScreen())
                Route("privacy", content: PrivacyScreen())
                Route("help", content: HelpScreen())
                Route("about", content: AboutScreen())
                
                Route("call-lobby/:id") { info in
                    CallScreen(projectId: Int(info.parameters["id"]!)!)
                }
                Route("project-rating/:id") { info in
                    RatingScreen(projectId: Int(info.parameters["id"]!)!)
                }
            }
        }
        .onAppear {
            onRouteAppeared()
        }
        .onChange(of: coordinator.deepLinkQueue) { _ in
            coordinator.setReadyAndFlushQueue()
        }
        .onOpenURL(perform: handleDeeplinking)
        .installToast(position: .bottom)
    }
    
    private func onRouteAppeared() {
        coordinator.setNavigator(navigator: navigator)
        
        if coordinator.hasQueue() {
            coordinator.setReadyAndFlushQueue()
        } else {
            navigator.navigate(initialRoute)
        }
    }
    
    private func handleDeeplinking(from url: URL) {
        print(url.path())
        // coordinator.handleDeepLink(url: url)
    }
}

#Preview {
    RootNavigationCoordinator()
}
