import SwiftUI
import Combine

struct TextFieldWithLabel: View {
    var label: String
    var placeholder: String
    @Binding var text: String
    var textLimit: Int = 0
    var keyboardType: UIKeyboardType = .default
    var error: String = ""
    
    var spacing: CGFloat = 8
    var textFont: Font = .alexandria14
    var textColor: Color = .mainGray
    var paddingEdges: Edge.Set = [.leading, .vertical]
    var padding: CGFloat = 22
    var radius: CGFloat = 18

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            Text(label)
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            DefaultTextField(
                placeholder: placeholder,
                text: $text,
                keyboardType: keyboardType,
                error: error,
                textFont: textFont,
                textColor: textColor,
                paddingEdges: paddingEdges,
                padding: padding,
                radius: radius
            )
            .onReceive(Just(text)) { _ in limitText() }
            
            if !error.isEmpty {
                Text(error)
                    .font(.alexandria10)
                    .foregroundColor(.red)
            }
            
            if textLimit > 0 {
                Text("\(String(text.count))/150")
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
            }
        }
    }
    
    func limitText() {
        if textLimit == 0 {
            return
        }
        if text.count > textLimit {
            text = String(text.prefix(textLimit))
        }
    }
}

#Preview {
    TextFieldWithLabel(label: "Label", placeholder: "Placeholder", text: .constant(""))
}
