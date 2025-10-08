import SwiftUI

struct RatingFlowersRepeater: View {
    @Binding var rating: Int
    
    var isInteractive: Bool = false
    var spacing: CGFloat = 4
    var iconSize: CGFloat = 16
    var activeColor: Color = .mainPurple
    var inactiveColor: Color = .gray
    
    var body: some View {
        HStack(spacing: spacing) {
            ForEach(1...5, id: \.self) { index in
                withAnimation(.easeInOut) {
                    Image("icon_flower_fill")
                        .resizable()
                        .frame(width: iconSize, height: iconSize)
                        .foregroundColor(index <= rating ? activeColor : inactiveColor)
                        .onTapGesture {
                            if isInteractive {
                                rating = index
                            }
                        }
                }
            }
        }
    }
}

#Preview {
    RatingFlowersRepeater(rating: .constant(5))
}
