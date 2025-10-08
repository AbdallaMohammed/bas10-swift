import SwiftUI
import SwiftUIRouter

struct EditProfileNavigationLink: View {
    let text: String
    let destination: String
    
    var body: some View {
        NavLink(to: destination) {
            HStack {
                Text(text)
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
                Spacer()
                Image("icon_caret_left")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.darkGray)
            }
        }
        .padding(.vertical, 16)
    }
}
