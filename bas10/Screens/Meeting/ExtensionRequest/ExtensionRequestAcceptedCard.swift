import SwiftUI

struct ExtensionRequestAcceptedCard: View {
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
                
                Text("تم الموافقة عل تمديد الجلسة لمدة 10 دقائق")
                    .font(.alexandria12)
                    .foregroundColor(.white)
            }
        }
        .onChange(of: extensionViewModel.showExtensionRequestAcceptedAlert) { boolVal in
            if boolVal {
                delay(5) {
                    extensionViewModel.dismissExtensionRequestAcceptedAlert()
                }
            }
        }
    }
}
