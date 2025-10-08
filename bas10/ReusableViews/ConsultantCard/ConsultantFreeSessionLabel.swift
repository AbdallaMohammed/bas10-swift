import SwiftUI

struct ConsultantFreeSessionLabel: View {
    let price: Double
    
    var iconHeight: CGFloat = 16
    var iconWidth: CGFloat = 16
    var fontSize: Font = .alexandria8
    var priceFontSize: Font = .alexandria12
    var symbolSize: CGFloat = 8
    
    var offsetX: CGFloat = -5
    var offsetY: CGFloat = -7
    
    var spacing: CGFloat = 4
    var horizontal: Bool = true
    
    var body: some View {
        if horizontal {
            HStack(spacing: spacing) {
                iconBody
                priceBody
            }
        } else {
            VStack(spacing: spacing) {
                iconBody
                priceBody
            }
        }
    }
    
    private var iconBody: some View {
        Image("icon_coin_vertical_fill")
            .resizable()
            .frame(width: iconWidth, height: iconHeight)
            .foregroundColor(.darkGray)
    }
    
    private var priceBody: some View {
        ZStack(alignment: .leading) {
            styledPrice(
                "\(price)",
                numberFont: fontSize,
                symbolSize: symbolSize,
                color: .darkGray
            )
            .strikethrough(true, color: colorBasedOnTheme())
            .offset(x: offsetX, y: offsetY)
            
            Text("مجاناً")
                .font(priceFontSize)
                .foregroundColorBasedOnTheme()
        }
    }
}

#Preview {
    ConsultantFreeSessionLabel(price: 10.0)
}
