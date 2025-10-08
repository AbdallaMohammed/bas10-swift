import SwiftUI

struct ChatTextCard: View {
    let authenticationManager: AuthenticationManager
    let message: String?
    let createdAt: String?
    let senderId: Int

    var body: some View {
        HStack(spacing: 8) {
            if let message {
                Text(message)
                    .font(.alexandria14)
                    .foregroundColor(senderId == authenticationManager.user?.id ? .white : .darkGray)
                    .padding(12)
                    .background(senderId == authenticationManager.user?.id ? colorBasedOnTheme() : colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
            
            Text(createdAt ?? "الآن")
                .font(.alexandria10)
                .foregroundColor(.darkGray)
        }
    }
}
