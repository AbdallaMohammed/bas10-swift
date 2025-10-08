import SwiftUI

struct PrivacyScreen: View {
    var body: some View {
        WebView(url: URL(string: "https://bas-10.com/privacy-policy?for=mobile")!)
            .withNavigationHeader(text: "سياسة الخصوصية")
    }
}

#Preview {
    PrivacyScreen()
}
