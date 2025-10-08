import SwiftUI

struct CustomerScreen: View {
    let customerId: Int

    @ObservedObject var viewModel = CustomerViewModel()

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                AvatarView(
                    url: viewModel.profile?.avatar ?? "#",
                    placeholder: Image("icon_avatar"),
                    size: 124,
                    bgColor: .clear
                )

                VStack(spacing: 8) {
                    Text(viewModel.profile?.name ?? "")
                        .font(.alexandria22)
                        .foregroundColor(.darkGray)

                    Text("انضم في \(viewModel.profile?.created_at ?? "")")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }

                HStack(spacing: 16) {
                    SimpleStatisticBox(
                        title: "الأشجار",
                        value: String(viewModel.profile?.projects.completed ?? 0),
                        iconName: "icon_tree_fill",
                        color: .mainGreen,
                        iconSize: 20
                    )

                    SimpleStatisticBox(
                        title: "الأزهار",
                        value: "5/\(String(viewModel.profile?.rating.avg ?? 0))",
                        iconName: "icon_flower_fill",
                        color: .mainGreen,
                        iconSize: 20
                    )
                }

                CustomerRatesView(
                    customerId: customerId,
                    customerName: viewModel.profile?.name ?? "",
                    rating: viewModel.profile?.rating
                )
            }
            .padding(16)
        }
        .withNavigationHeader()
        .onAppear {
            Task {
                await viewModel.getCustomer(customerId: customerId)
            }
        }
    }
}
