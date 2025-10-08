import SwiftUI

struct HorizontalIconWithText: View {
    let iconName: String
    let text: String
    var spacing: CGFloat = 2
    var iconColor: Color = .mainPurple
    var iconWidth: CGFloat = 16
    var iconHeight: CGFloat = 16
    var textFont: Font = .alexandria10
    var textColor: Color = .darkGray
    var hasCurrencySymbol: Bool = false
    
    var body: some View {
        HStack(spacing: spacing) {
            Image(iconName)
                .resizable()
                .frame(width: iconWidth, height: iconHeight)
                .foregroundColor(iconColor)
            
            if hasCurrencySymbol {
                styledPrice(text, numberFont: textFont, symbolSize: 12, color: textColor)
            } else {
                Text(text)
                    .font(textFont)
                    .foregroundColor(textColor)
            }
        }
    }
}
