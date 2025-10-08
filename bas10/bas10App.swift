import SwiftUI
import SwiftUIRouter

@main
struct bas10App: App {
    @UIApplicationDelegateAdaptor(RootDelegate.self) var appDelegate
    @StateObject private var coordinator = AppCoordinator()
    
    var body: some Scene {
        WindowGroup {
            // TODO: no force RTL
            RootCoordinator()
                .environmentObject(coordinator)
                .environment(\.locale, Locale(identifier: "ar"))
                .environment(\.layoutDirection, .rightToLeft)
                .preferredColorScheme(.light)
                .onAppear {
                    appDelegate.app = self
                }
        }
    }
    
    func handleDeeplinking(from url: URL) async {
        coordinator.handleDeepLink(url: url)
    }
}
