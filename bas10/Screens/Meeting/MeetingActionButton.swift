import SwiftUI

struct MeetingActionButton: View {
    var height: CGFloat = 56
    var width: CGFloat = 64
    
    var icon: String
    var iconSize: CGFloat = 24
    var iconColor: Color = .mainPurple
    var bgColor: Color = .white
    var disabled: Bool = false
    var action: () -> Void
    
    var body: some View {
        Button(
            action: action,
            label: {
                Image(icon)
                    .resizable()
                    .frame(width: iconSize, height: iconSize)
                    .foregroundColor(iconColor)
            }
        )
        .disabled(disabled)
        .frame(width: width, height: height)
        .background(bgColor)
        .clipShape(Capsule())
        .opacity(disabled ? 0.6 : 1)
    }
}

#Preview {
    MeetingActionButton(
        icon: "icon_phone_x_fill",
        action: {}
    )
}
