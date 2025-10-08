import SwiftUI

struct SettingsListRowButton: View {
    var title: String
    var iconName: String
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            HStack {
                HStack(spacing: 16) {
                    Image(iconName)
                        .resizable()
                        .foregroundColor(.darkGray)
                        .frame(width: 24, height: 24)
                    
                    Text(title)
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
                
                Spacer()
                
                Image("icon_caret_left")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.mainGray)
            }
        })
    }
}

#Preview {
    SettingsListRowButton(
        title: "My Profile",
        iconName: "icon_user_circle"
    ) {}
}
