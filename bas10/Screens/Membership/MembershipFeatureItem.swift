import SwiftUI

struct MembershipFeatureItem: View {
    var text: String
    var included: Bool = true
    
    var body: some View {
        HStack(spacing: 8) {
            Image(included ? "icon_check" : "icon_x")
                .resizable()
                .frame(width: 24, height: 24)
                .foregroundColorBasedOnTheme()
            
            Text(text)
                .font(.alexandria16)
                .foregroundColor(.darkGray)
        }
    }
}
