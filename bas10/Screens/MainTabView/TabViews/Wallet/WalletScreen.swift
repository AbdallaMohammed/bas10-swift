import SwiftUI
import AutoResizingSheet

struct WalletScreen: View {
    @ObservedObject var viewModel = WalletViewModel()

    @State var showAmountSelectorBottomSheet = false

    var body: some View {
        ScrollView(showsIndicators: false) {
            Header().padding(.top, 4)

            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    if viewModel.isLoading {
                        ProgressView()
                    } else {
                        styledPrice(
                            "\(String(format: "%.2f", viewModel.wallet?.balance ?? 0))",
                            numberFont: .alexandria34,
                            symbolSize: 34,
                            color: .darkGray
                        )
                        .fontWeight(.bold)

                        Text("رصيد محفظتك")
                            .font(.alexandria14)
                            .foregroundColor(.mainGray)
                    }
                }

                if UserPreferences.shared.isCustomerTheme {
                    HStack(spacing: 16) {
                        CustomButton(
                            text: "شحن رصيد",
                            action: {
                                showAmountSelectorBottomSheet.toggle()
                            },
                            isLoading: viewModel.isLoading,
                            isFullWidth: true
                        )
                    }
                }

                WalletTransactions()
            }
            .padding(.top, 24)
            .padding(.horizontal, 16)
        }
        .autoResizingSheet(isPresented: $showAmountSelectorBottomSheet, content: {
            AmountSelectorBottomSheet(
                isPresented: $showAmountSelectorBottomSheet,
                onFinish: fetchWallet
            )
        })
        .onAppear(perform: fetchWallet)
    }

    private func fetchWallet() {
        Task {
            await viewModel.fetchWallet()
        }
    }
}

#Preview {
    WalletScreen()
}
