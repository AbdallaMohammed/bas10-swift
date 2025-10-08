import SwiftUI

struct RoundedSettingsIcon: View {
    var iconName: String
    var action: () -> Void
    
    var body: some View {
        IconButton(
            iconName: iconName,
            iconWidth: 42,
            iconHeight: 42,
            iconColor: .mainGreen,
            iconPadding: 8,
            action: action
        )
        .background(Color.fromHexString("#ECFFFB"))
        .clipShape(Circle())
    }
}
