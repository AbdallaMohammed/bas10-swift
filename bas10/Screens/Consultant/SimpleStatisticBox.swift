import SwiftUI

struct SimpleStatisticBox: View {
    var title: String
    var value: String
    var iconName: String
    var color: Color = .mainGreen
    var iconSize: CGFloat = 20
    
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(iconName)
                .resizable()
                .frame(width: iconSize, height: iconSize)
                .foregroundColor(color)
            
            Text(title)
                .font(.alexandria12)
                .foregroundStyle(Color.darkGray)
            
            Text(value)
                .font(.alexandria12)
                .foregroundStyle(color)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .background(Color.lightPurple)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}

#Preview {
    SimpleStatisticBox(title: "Test", value: "100", iconName: "icon_tree_fill")
}
