import SwiftUI

struct VerticalIconWithText: View {
    let iconName: String
    let text: String
    var spacing: CGFloat = 2
    var iconColor: Color = .mainPurple
    var iconWidth: CGFloat = 16
    var iconHeight: CGFloat = 16
    var textFont: Font = .alexandria12
    var textColor: Color = .darkGray
    var hasCurrencySymbol: Bool = false
    
    var body: some View {
        VStack(spacing: spacing) {
            Image(iconName)
                .resizable()
                .frame(width: iconWidth, height: iconHeight)
                .foregroundColor(iconColor)
            
            if hasCurrencySymbol {
                styledPrice(text, numberFont: textFont, color: textColor)
            } else {
                Text(text)
                    .font(textFont)
                    .foregroundColor(textColor)
            }
        }
    }
}
