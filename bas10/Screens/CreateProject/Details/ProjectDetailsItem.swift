import SwiftUI

struct ProjectDetailsItem: View {
    let title: String
    let content: String
    var hasCurrencySymbol: Bool = false
    
    var body: some View {
        HStack {
            Text(title)
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            Spacer()
            
            if hasCurrencySymbol {
                styledPrice(content, numberFont: .alexandria14, symbolSize: 14, color: .mainPurple)
            } else {
                Text(content)
                    .font(.alexandria14)
                    .foregroundColor(.mainPurple)
            }
        }
    }
}

#Preview {
    ProjectDetailsItem(title: "Hello", content: "Content")
}
