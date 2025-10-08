import SwiftUI

struct NewUpdateAvailableCard: View {
    @State var isUpdateAvailable: Bool = false
    
    var body: some View {
        ZStack(alignment: .bottom) {
            if isUpdateAvailable {
                Color.black.opacity(0.1)
                    .ignoresSafeArea(.all)
                    .onTapGesture {
                        hideUpdateCard()
                    }
                
                NewUpdateAlert()
                    .onAppear(perform: dismissUpdateCard)
            }
        }
        .onAppear(perform: checkAppVersion)
    }
    
    private func checkAppVersion() {
        let latestVersion = RootState.shared.latestVersion
        let currentVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        
        withAnimation(.spring) {
            isUpdateAvailable = latestVersion != currentVersion
        }
    }
    
    private func dismissUpdateCard() {
        delay(10) {
            hideUpdateCard()
        }
    }
    
    private func hideUpdateCard() {
        withAnimation(.spring) {
            isUpdateAvailable = false
        }
    }
}

#Preview {
    NewUpdateAvailableCard()
}
