import SwiftUI

struct ExtensionRequestIncomingCard: View {
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    init(extensionViewModel: ExtensionViewModel) {
        self.extensionViewModel = extensionViewModel
    }
    
    var body: some View {
        ExtensionRequestBaseCard {
            HStack(spacing: 8) {
                Text("هل توافق على تمديد الجلسة لمدة 10 دقائق؟")
                    .font(.alexandria12)
                    .foregroundColor(.white)
                
                Spacer()
                
                ExtensionRequestCardButton(
                    icon: "icon_check_circle_fill",
                    action: acceptRequest,
                    isLoading: extensionViewModel.isLoading
                )
                
                ExtensionRequestCardButton(
                    icon: "icon_x_circle_fill",
                    action: rejectRequest,
                    disabled: extensionViewModel.isLoading,
                    bgColor: .mainRed,
                    iconColor: .white
                )
            }
        }
    }
    
    private func acceptRequest() {
        Task {
            await extensionViewModel.acceptExtensionRequest()
        }
    }
    
    private func rejectRequest() {
        Task {
            await extensionViewModel.rejectExtensionRequest()
        }
    }
}
