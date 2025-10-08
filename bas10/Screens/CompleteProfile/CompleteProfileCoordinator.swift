import SwiftUI
import SwiftUIRouter

struct CompleteProfileCoordinator: View {
    @EnvironmentObject private var navigator: Navigator
    
    @ObservedObject var authenticationManager = AuthenticationManager.shared
    
    var body: some View {
        VStack(spacing: 0) {
            Route("customer", content: CompleteProfileScreen())
            Route("consultant", content: ConsultantCompleteProfileScreen())
        }
        .onAppear {
            if authenticationManager.getType() == "customer" {
                navigator.navigate("/complete-profile/customer")
            } else {
                navigator.navigate("/complete-profile/consultant")
            }
        }
    }
}

#Preview {
    CompleteProfileCoordinator()
}
