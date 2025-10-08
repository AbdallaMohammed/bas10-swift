import SwiftUI

struct StyledPriceText: View {
    let price: String
    let numberFont: Font
    let symbolSize: CGFloat
    let color: Color

    var body: some View {
        let symbol = "\u{E900}"
        let numberPart = price.replacingOccurrences(of: symbol, with: "")
        
        Text("")
            + Text(symbol)
                .font(.custom("saudi_riyal", size: symbolSize))
                .foregroundColor(color)
            + Text(numberPart)
                .font(numberFont)
                .foregroundColor(color)
    }
}
