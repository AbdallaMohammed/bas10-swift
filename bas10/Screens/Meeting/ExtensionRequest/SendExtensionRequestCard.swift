import SwiftUI

struct SendExtensionRequestCard: View {
    let price: Double
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    init(price: Double, extensionViewModel: ExtensionViewModel) {
        self.price = price
        self.extensionViewModel = extensionViewModel
    }
    
    var body: some View {
        ExtensionRequestBaseCard {
            HStack(spacing: 8) {
                HStack(spacing: 2) {
                    Text("هل ترغب في تمديد الجلسة لمدة 10 دقائق؟ مقابل")
                        .font(.alexandria12)
                        .foregroundColor(.white)
                    
                    styledPrice(
                        "\(String(price))",
                        numberFont: .alexandria12,
                        symbolSize: 10,
                        color: .white
                    )
                }
                
                Spacer()
                
                ExtensionRequestCardButton(
                    icon: "icon_check_circle_fill",
                    action: sendRequest,
                    isLoading: extensionViewModel.isLoading
                )
                
                ExtensionRequestCardButton(
                    icon: "icon_x_circle_fill",
                    action: dismissRequest,
                    disabled: extensionViewModel.isLoading,
                    bgColor: .mainRed,
                    iconColor: .white
                )
            }
        }
    }
    
    private func sendRequest() {
        Task {
            await extensionViewModel.sendExtensionRequest()
        }
    }
    
    private func dismissRequest() {
        extensionViewModel.dismissExtenionRequestAlert()
    }
}
