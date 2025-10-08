import SwiftUI

struct HelpScreen: View {
    @Environment(\.openURL) var openURL
    
    private var whatsappLink: String {
        "https://wa.me/\(RootState.shared.whatsappHelpNumber ?? "")"
    }
    
    var body: some View {
        Group {
            CenterInScrollView {
                Text("التواصل عبر نافذة واتساب :)")
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
            }
        }
        .withNavigationHeader(text: "الدعم والمساعدة")
        .onAppear(perform: openWhatsapp)
    }
    
    private func openWhatsapp() {
        openURL(URL(string: whatsappLink)!)
    }
}

#Preview {
    HelpScreen()
}
