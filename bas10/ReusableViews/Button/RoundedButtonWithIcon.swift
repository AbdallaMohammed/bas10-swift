import SwiftUI

struct RoundedButtonWithIcon<Content: View>: View {
    var action: () -> Void
    var content: () -> Content
    
    var body: some View {
        Button(action: action) {
            content()
                .padding(.all, 12)
                .background(.clear)
                .clipShape(Circle())
                .overlay(Circle().stroke(Color.fromHexString("#938F94"), lineWidth: 1))
        }
    }
}

#Preview {
    RoundedButtonWithIcon(action: {}) {
        Image("")
    }
}
