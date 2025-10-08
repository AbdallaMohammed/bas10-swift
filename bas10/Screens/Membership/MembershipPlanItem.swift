import SwiftUI

struct MembershipPlanItem: View {
    let icon: String
    let title: String
    let price: String
    var free: Bool = false
    
    @Binding var isSelected: Bool
    
    var body: some View {
        HStack(spacing: 16) {
            Image(icon)
                .resizable()
                .frame(width: 40, height: 40)
                .foregroundColorBasedOnTheme()
            
            Text(title)
                .font(.alexandria16)
                .foregroundColor(.darkGray)
            
            Spacer()
            
            if free {
                Text(price)
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
            } else {
                styledPrice(price, numberFont: .alexandria16, color: .darkGray)
            }
        }
        .padding(16)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(
                    isSelected
                        ? colorBasedOnTheme()
                        : colorBasedOnTheme(colors: [.lightPurple, .lightGreen]),
                    lineWidth: 2
                )
        )
        .overlay(
              Group {
                  if isSelected {
                      Image(systemName: "checkmark.circle.fill")
                          .resizable()
                          .frame(width: 24, height: 24)
                          .foregroundColorBasedOnTheme()
                          .background(Color.white.clipShape(Circle()))
                          .padding(4)
                          .offset(x: 8, y: -12)
                  }
              },
              alignment: .topTrailing
          )
    }
}
