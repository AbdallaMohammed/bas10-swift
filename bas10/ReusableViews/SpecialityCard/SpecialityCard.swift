import SwiftUI

struct SpecialityCard: View {
    var speciality: Speciality
    @Binding var isSelected: Bool
    var iconSize: CGFloat = 32
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }, label: {
            VStack(spacing: 4) {
                SpecialityImageView(
                    speciality: speciality,
                    iconSize: iconSize,
                    isSelected: isSelected
                )

                Text(speciality.text)
                    .font(.alexandria12)
                    .foregroundColor(isSelected ? colorBasedOnTheme(colors: [.mainPurple, .mainGreen]) : .mainGray)
            }
        })
        .padding(0)
    }
}
