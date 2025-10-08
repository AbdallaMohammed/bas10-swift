import SwiftUI

struct OnlineMinutesButton: View {
    @ObservedObject private var authenticationManager: AuthenticationManager
    
    var action: () -> Void
    
    @State private var remainingSeconds: Int
    private var timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    private var timeFormatted: String {        
        let minutes = remainingSeconds / 60
        let seconds = remainingSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    init(
        authenticationManager: AuthenticationManager,
        action: @escaping () -> Void
    ) {
        self.authenticationManager = authenticationManager
        self.remainingSeconds = authenticationManager.onlineMinutes * 60
        self.action = action
    }

    var body: some View {
        Button(action: action, label: {
            VStack(alignment: .center, spacing: 5) {
                Image("icon_timer_custom")
                    .resizable()
                    .frame(width: 40, height: 40)
                
                Text(timeFormatted)
                    .font(.alexandria10)
                    .foregroundColor(.mainGreen)
            }
            .padding(.top, 8)
        })
        .onReceive(timer) { _ in
            if remainingSeconds > 0 {
                remainingSeconds -= 1
            } else {
                onEnd()
            }
        }
        .onChange(of: authenticationManager.onlineMinutes) { minutes in
            self.remainingSeconds = minutes * 60
        }
    }
    
    private func onEnd() {
        authenticationManager.setOnlineMinutes(0)
    }
}
