import SwiftUI

struct WalletTransactionItem: View {
    var item: WalletTransaction

    var body: some View {
        HStack(alignment: .center, spacing: 8) {
            VStack {
                Image(item.isDeposit() ? "icon_hand_arrow_down" : "icon_hand_arrow_up")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColorBasedOnTheme()
            }
            .frame(width: 48, height: 48)
            .backgroundBasedOnTheme(colors: [.fromHexString("#D2BCFF"), .fromHexString("#B8FFEA")])
            .clipShape(Circle())

            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("مكتملة")
                        .font(.alexandria10)
                        .foregroundColor(.fromHexString("#48464A"))

                    Spacer()

                    Text(item.created_at_formatted)
                        .font(.alexandria10)
                        .foregroundColor(.fromHexString("#48464A"))
                }

                Text(item.name)
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)

                HStack {
                    HStack(spacing: 4) {
                        CustomAsyncImage(
                            url: item.user.avatar,
                            defaultIcon: Image(systemName: "user"),
                            customImage: { image in
                                image
                                    .resizable()
                                    .frame(width: 24, height: 24)
                                    .clipShape(Circle())
                            }
                        )

                        Text(item.user.name)
                            .font(.alexandria12)
                            .foregroundColor(.fromHexString("#48464A"))
                    }

                    Spacer()

                    styledPrice("\(String(format: "%.2f", item.amount))", numberFont: .alexandria14, color: .darkGray)
                }
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
