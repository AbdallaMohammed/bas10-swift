import SwiftUI

struct DefaultTextField: View {
    var placeholder: String
    @Binding var text: String
    var keyboardType: UIKeyboardType = .default
    var error: String = ""
    
    var textFont: Font = .alexandria14
    var textColor: Color = .mainGray
    var paddingEdges: Edge.Set = [.leading, .vertical]
    var padding: CGFloat = 22
    var radius: CGFloat = 18
    
    var body: some View {
        TextField(placeholder, text: $text)
            .keyboardType(keyboardType)
            .font(textFont)
            .foregroundColor(textColor)
            .padding(paddingEdges, padding)
            .background(colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
            .clipShape(RoundedRectangle(cornerRadius: radius))
            .roundedCornerWithBorder(lineWidth: error.isEmpty ? 0 : 1, borderColor: .red, radius: radius, corners: .allCorners)
    }
}
