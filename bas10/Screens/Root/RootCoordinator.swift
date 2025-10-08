import SwiftUI
import SwiftUIRouter

struct RootCoordinator: View {
    @StateObject private var rootViewModel = RootViewModel()

    var body: some View {
        Router {
            if rootViewModel.isAppStartCompleted {
                if rootViewModel.isOnboardingCompleted {
                    ZStack(alignment: .bottom) {
                        RootNavigationCoordinator()
                        NewUpdateAvailableCard()
                    }
                } else {
                    OnboardingContainer(onSkip: onSkipOnboarding)
                }
            } else {
                SplashScreen()
                    .onAppear {
                        onAppStart()
                    }
            }
        }
    }
    
    private func onAppStart() {
        Task { @MainActor in
            do {
                try await rootViewModel.start()
            } catch {
                print("Error while starting app")
            }
        }
    }
    
    private func onSkipOnboarding() {
        rootViewModel.skipOnboarding()
    }
}

#Preview {
    RootCoordinator()
}
