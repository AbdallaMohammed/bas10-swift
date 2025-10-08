import SwiftUI

struct CapsuleButton: View {
    let text: String
    let icon: String
    var isSelected: Bool
    let action: () -> Void
    
    var spacing: CGFloat = 4
    var iconSize: CGFloat = 22
    var iconColor: Color = .fromHexString("#48464A")
    var paddingHorizontal: CGFloat = 8
    var paddingVertical: CGFloat = 8
    
    var defaultColor: Color = .mainGray
    var selectedColor: Color = colorBasedOnTheme()
    var borderColor: Color = .fromHexString("#938F94")
    
    var textFont: Font = .alexandria12
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: spacing) {
                Image(icon)
                    .resizable()
                    .frame(width: iconSize, height: iconSize)
                    .foregroundColor(isSelected ? selectedColor : iconColor)
                
                Text(text)
                    .font(textFont)
                    .foregroundColor(isSelected ? selectedColor : defaultColor)
            }
        }
        .padding(.horizontal, paddingHorizontal)
        .padding(.vertical, paddingVertical)
        .overlay(
            Capsule()
                .stroke(isSelected ? colorBasedOnTheme() : borderColor, lineWidth: 1)
        )
        .clipShape(Capsule())
    }
}
