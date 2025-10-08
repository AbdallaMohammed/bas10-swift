import SwiftUI

struct TextFieldWithIcon: View {
    var icon: Image
    var placeholder: String = "..."
    var iconColor: Color = .mainGray
    var iconWidth: CGFloat = 16
    var iconHeight: CGFloat = 16
    var textFont: Font = .alexandria14
    var textColor: Color = .mainGray
    var paddingEdges: Edge.Set = [.leading, .vertical]
    var padding: CGFloat = 18
    var radius: CGFloat = 24
    var bgColor: Color = colorBasedOnTheme(colors: [.lightPurple, .lightGreen])
    
    @Binding var text: String
    
    var body: some View {
        HStack {
            icon
                .resizable()
                .frame(width: iconWidth, height: iconHeight)
                .foregroundColor(iconColor)
            
            TextField(placeholder, text: $text)
                .font(textFont)
                .foregroundColor(textColor)
                .padding(paddingEdges, padding)
            
            if !text.isEmpty {
                Button(action: {
                    text = ""
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.darkGray)
                        .frame(width: iconWidth, height: iconHeight)
                }
            }
        }
        .padding()
        .background(bgColor)
        .cornerRadius(radius)
    }
}
