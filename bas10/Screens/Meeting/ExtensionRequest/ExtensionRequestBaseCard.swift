import SwiftUI

struct ExtensionRequestBaseCard<Content: View>: View {
    var leadingPadding: CGFloat = 12
    var trailingPadding: CGFloat = 8
    
    var content: () -> Content
    
    var body: some View {
        content()
            .padding(.leading, leadingPadding)
            .padding([.trailing, .vertical], trailingPadding)
            .backgroundBasedOnTheme()
            .clipShape(Capsule())
    }
}
