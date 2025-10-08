import SwiftUI

struct RoundedTextViewWithIcon: View {
    var icon: String
    var text: String

    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }, label: {
            HStack(spacing: 8) {
                CustomAsyncImage(
                    url: icon,
                    defaultIcon: Image(systemName: ""),
                    customImage: { image in
                        image
                            .resizable()
                            .renderingMode(.template)
                            .frame(width: 24, height: 24)
                            .foregroundColor(isSelected ? .white : colorBasedOnTheme())
                    }
                )
                
                Text(text)
                    .font(.alexandria12)
                    .foregroundColor(isSelected ? .white : .darkGray)
            }
        })
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(isSelected ? colorBasedOnTheme() : .clear)
        .overlay(
            Capsule()
                .stroke(isSelected ? colorBasedOnTheme() : .darkGray, lineWidth: 1)
        )
        .clipShape(Capsule())
    }
}
