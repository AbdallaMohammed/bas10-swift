import SwiftUI

struct RatingItem: View {
    var text: String
    @Binding var count: Int
    var isInteractive: Bool = false
    var iconSize: CGFloat = 16
    
    var body: some View {
        HStack {
            Text(text)
                .font(.alexandria12)
                .foregroundColor(.darkGray)
            Spacer()
            RatingFlowersRepeater(
                rating: $count,
                isInteractive: isInteractive,
                iconSize: iconSize
            )
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    RatingItem(text: "Test", count: .constant(5))
}
