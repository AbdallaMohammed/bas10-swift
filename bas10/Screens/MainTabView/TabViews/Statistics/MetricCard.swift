import SwiftUI

struct MetricCard: View {
    let title: String
    let value: String
    
    var hasCurrencySymbol: Bool = false
    var bgColor: Color = .lightGreen
    var contentColor: Color = .mainGreen
    var secondaryColor: Color = .darkGray
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if hasCurrencySymbol {
                styledPrice(value, numberFont: .alexandria20, symbolSize: 20, color: contentColor)
            } else {
                Text(value)
                    .font(.alexandria20)
                    .foregroundColor(contentColor)
            }
            
            Text(title)
                .font(.alexandria12)
                .foregroundColor(secondaryColor)
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(bgColor)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}

#Preview {
    MetricCard(title: "Metric 1", value: "Value 1")
}
