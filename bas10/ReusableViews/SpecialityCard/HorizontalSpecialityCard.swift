import SwiftUI

struct HorizontalSpecialityCard: View {
    var speciality: Speciality
    @Binding var isSelected: Bool
    
    var spacing: CGFloat = 4
    var iconSize: CGFloat = 22
    var iconColor: Color = .clear
    var paddingHorizontal: CGFloat = 8
    var paddingVertical: CGFloat = 8
    
    var defaultColor: Color = .mainGray
    var selectedColor: Color = colorBasedOnTheme()
    var borderColor: Color = .fromHexString("#938F94")
    
    var textFont: Font = .alexandria12
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }) {
            HStack(spacing: spacing) {
                CustomAsyncImage(
                    url: speciality.media,
                    defaultIcon: Image(systemName: ""),
                    customImage: { image in
                        image
                            .resizable()
                            .renderingMode(.template)
                            .frame(width: iconSize, height: iconSize)
                            .foregroundColor(isSelected ? selectedColor : iconColor)
                    }
                )
                
                Text(speciality.text)
                    .font(textFont)
                    .foregroundColor(isSelected ? selectedColor : defaultColor)
            }
        }
        .padding(.horizontal, paddingHorizontal)
        .padding(.vertical, paddingVertical)
        .overlay(
            Capsule()
                .stroke(isSelected ? colorBasedOnTheme() : borderColor, lineWidth: 1)
        )
        .clipShape(Capsule())
    }
}
