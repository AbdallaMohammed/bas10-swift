import SwiftUI
import SwiftUIRouter

struct AuthenticateWithSocialMedia: View {
    @EnvironmentObject private var navigator: Navigator
    
    var type: String = "customer"
    
    @StateObject var authViewModel = AuthViewModel()
    
    var body: some View {
        HStack(alignment: .center, spacing: 40) {
            RoundedButtonWithIcon(action: signInWithGoogle, content: {
                VStack {
                    if !authViewModel.isLoading {
                        Image("icon_google")
                            .resizable()
                            .frame(width: 18, height: 18)
                    } else {
                        ProgressView()
                            .frame(width: 18, height: 18)
                    }
                }
            })
            
            RoundedButtonWithIcon(action: signInWithApple, content: {
                VStack {
                    if !authViewModel.isLoading {
                        Image("icon_apple")
                            .resizable()
                            .frame(width: 18, height: 18)
                    } else {
                        ProgressView()
                            .frame(width: 18, height: 18)
                    }
                }
            })
        }
        .onChange(of: authViewModel.isLoggedIn) { boolVal in
            if boolVal {
                navigator.navigate(authViewModel.socialAccountType == "customer" ? "/home/consultants" : "/complete-profile")
            }
        }
    }
    
    private func signInWithGoogle() {
        Task {
            try await authViewModel.signInWithGoogle(type: type)
        }
    }
    
    private func signInWithApple() {
        authViewModel.signInWithApple(type: type)
    }
}

#Preview {
    AuthenticateWithSocialMedia()
}
