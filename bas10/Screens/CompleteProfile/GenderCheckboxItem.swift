import SwiftUI

struct GenderCheckboxItem: View {
    var icon: String
    var title: String
    var iconSize: CGFloat = 80

    @Binding var isSelected: Bool
    
    var body: some View {
        VStack {
            Image(icon)
                .resizable()
                .frame(width: iconSize, height: iconSize)
                .foregroundColorBasedOnTheme()

            Text(title)
                .font(.alexandria16)
                .foregroundColor(isSelected ? colorBasedOnTheme() : .darkGray)
        }
        .padding(.vertical, 28)
        .frame(maxWidth: .infinity)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .roundedCornerWithBorder(lineWidth: 1, borderColor: isSelected ? colorBasedOnTheme() : .clear, radius: 16, corners: .allCorners)
        .onTapGesture {
            isSelected.toggle()
        }
    }
}
