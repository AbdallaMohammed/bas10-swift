import SwiftUI

struct AmountSelectorBottomSheet: View {
    @Binding var isPresented: Bool
    
    var amounts: [Double] = [10, 20, 50, 100, 150, 500]
    
    @State var selectedAmount: Double = 10
    @State var showBillPayUrl: Bool = false
    
    @StateObject var viewModel = WalletViewModel()
    
    var onFinish: (() -> Void)?
    var onCancel: (() -> Void)?
    
    var body: some View {
        BaseSheetView(title: "شراء") {
            VStack(spacing: 16) {
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 16), GridItem(.flexible(), spacing: 16)], spacing: 16) {
                    ForEach(amounts, id: \.self) { amount in
                        WalletAmountCard(
                            amount: amount,
                            isSelected: selectedAmount == amount,
                            action: { selectedAmount = amount }
                        )
                    }
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                HStack {
                    CustomButton(
                        text: "شراء",
                        action: chargeWallet,
                        isLoading: viewModel.isLoading,
                        isFullWidth: true
                    )
                }
                .padding(16)
                .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
            }
        }
        .onChange(of: viewModel.billId) { billId in
            showBillPayUrl = true
        }
        .fullScreenCover(isPresented: $showBillPayUrl, content: {
            WebView(
                url: URL(string: viewModel.getPaymentUrl())!,
                onRedirect: { url in
                    if url.absoluteString == viewModel.getPaymentDoneUrl() {
                        onPaymentDone()
                    } else if url.absoluteString == viewModel.getPaymentCancelUrl() {
                        
                    }
                }
            ).withNavigationHeader()
        })
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func chargeWallet() {
        Task {
            await viewModel.walletDeposit(amount: selectedAmount)
        }
    }
    
    private func onPaymentDone() {
        showBillPayUrl = false
        isPresented = false
        
        onFinish?()
    }
    
    private func onPaymentCancel() {
        showBillPayUrl = false
        isPresented = false
        
        onCancel?()
    }
}

#Preview {
    AmountSelectorBottomSheet(isPresented: .constant(true))
}
