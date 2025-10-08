import SwiftUI

struct DividerWithText: View {
    var text: String
    var horizontalPadding: CGFloat = 8
    var horizontalSpacing: CGFloat = 2
    var color: Color = .mainGray
    
    var body: some View {
        HStack(spacing: horizontalSpacing) {
            line
            Text(text)
                .font(.alexandria10)
                .foregroundColor(color)
            line
        }
    }
    
    var line: some View {
        VStack {
            Divider()
                .background(color)
        }.padding(horizontalPadding)
    }
}

#Preview {
    DividerWithText(text: "OR")
}
