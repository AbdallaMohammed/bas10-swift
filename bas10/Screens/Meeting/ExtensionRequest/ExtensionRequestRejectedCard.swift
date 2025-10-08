import SwiftUI

struct ExtensionRequestRejectedCard: View {
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    init(extensionViewModel: ExtensionViewModel) {
        self.extensionViewModel = extensionViewModel
    }
    
    var body: some View {
        ExtensionRequestBaseCard {
            HStack(spacing: 8) {
                Image("icon_timer_fill")
                    .resizable()
                    .frame(width: 20, height: 20)
                    .foregroundColor(.white)
                
                Text("يعتذر البستاني عن طلب التمديد")
                    .font(.alexandria12)
                    .foregroundColor(.white)
            }
        }
        .onChange(of: extensionViewModel.showExtensionRequestRejectedAlert) { boolVal in
            if boolVal {
                delay(5) {
                    extensionViewModel.dismissExtensionRequestRejectedAlert()
                }
            }
        }
    }
}
