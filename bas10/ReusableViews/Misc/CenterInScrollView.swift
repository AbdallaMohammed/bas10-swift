import SwiftUI

struct CenterInScrollView<Content: View>: View {
    var content: () -> Content
    
    var body: some View {
        VStack {
            content()
        }
        .frame(maxWidth: .infinity)
        .frame(height: UIScreen.main.bounds.height / 2)
    }
}
