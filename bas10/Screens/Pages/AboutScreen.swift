import SwiftUI

struct AboutScreen: View {
    var body: some View {
        WebView(url: URL(string: "https://bas-10.com?for=mobile")!)
            .withNavigationHeader(text: "عن بستن")
    }
}

#Preview {
    AboutScreen()
}
