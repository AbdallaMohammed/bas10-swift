import SwiftUI
import Combine

struct CustomTextEditor: View {
    @Binding var text: String
    var label: String
    var limit: Int
    var spacing: CGFloat = 8
    var cornerRadius: CGFloat = 24
    
    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            Text(label)
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            TextEditor(text: $text)
                .font(.alexandria12)
                .foregroundColor(.darkGray)
                .multilineTextAlignment(.leading)
                .padding(.vertical, 16)
                .padding(.horizontal, 24)
                .frame(height: 152, alignment: .top)
                .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
                .clipShape(RoundedCorner(radius: cornerRadius, corners: .allCorners))
                .onReceive(Just(text)) { _ in limitText() }
                .transparentScrolling()
            
            Text("\(String(text.count))/\(String(limit))")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
        }
    }
    
    private func limitText() {
        if text.count > limit {
            text = String(text.prefix(limit))
        }
    }
}

#Preview {
    CustomTextEditor(text: .constant(""), label: "", limit: 70)
}
