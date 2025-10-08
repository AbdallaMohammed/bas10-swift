import SwiftUI

struct TermsScreen: View {
    var body: some View {
        WebView(url: URL(string: "https://bas-10.com/terms-and-conditions?for=mobile")!)
            .withNavigationHeader(text: "الشروط والأحكام")
    }
}

#Preview {
    TermsScreen()
}
