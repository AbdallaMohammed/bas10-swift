import SwiftUI

struct IconButton: View {
    var iconName: String
    var iconWidth: CGFloat = 16
    var iconHeight: CGFloat = 16
    var iconColor: Color = .darkGray
    var iconPadding: CGFloat = 0
    
    var disabled: Bool = false
    
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            Image(iconName)
                .resizable()
                .padding(.all, iconPadding)
                .frame(width: iconWidth, height: iconHeight)
                .foregroundColor(iconColor)
        })
        .disabled(disabled)
        .opacity(disabled ? 0.4 : 1)
    }
}
