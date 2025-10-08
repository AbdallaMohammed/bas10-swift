import SwiftUI

struct ListView<Content: View>: View {
    var spacing: CGFloat = 32
    @ViewBuilder var content: () -> Content
    
    var body: some View {
        VStack(spacing: spacing) {
            content()
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

#Preview {
    ListView {
        Text("Hello, World!")
    }
}
