import SwiftUI

struct RoundedTextView: View {
    var text: String
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }, label: {
            Text(text)
                .font(.alexandria12)
                .foregroundColor(isSelected ? .white : .darkGray)
        })
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(isSelected ? colorBasedOnTheme() : .clear)
        .overlay(
            Capsule()
                .stroke(isSelected ? colorBasedOnTheme() : .fromHexString("#938F94"), lineWidth: 1)
        )
        .clipShape(Capsule())
    }
}
