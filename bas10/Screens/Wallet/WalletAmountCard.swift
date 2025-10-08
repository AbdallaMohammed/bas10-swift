import SwiftUI

struct WalletAmountCard: View {
    var amount: Double
    var isSelected: Bool = false
    var action: () -> Void

    var body: some View {
        Button(action: action, label: {
            HStack(alignment: .center, spacing: 8) {
                Image("icon_coin_vertical_fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColorBasedOnTheme()

                styledPrice("\(String(format: "%.2f", amount))", numberFont: .alexandria16, color: .darkGray)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 26)
            .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .roundedCornerWithBorder(
                lineWidth: 1,
                borderColor: isSelected ? colorBasedOnTheme() : .clear,
                radius: 16,
                corners: .allCorners
            )
        })
    }
}

#Preview {
    WalletAmountCard(amount: 9.99, action: {})
}
