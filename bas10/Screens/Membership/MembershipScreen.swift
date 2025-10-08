import SwiftUI

struct MembershipScreen: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("بستن على كيفك 😍")
                        .font(.alexandria22)
                        .foregroundColor(.darkGray)
                    
                    Text("العضويات غير مفعلة خلال هذه المرحلة التجريبية")
                        .font(.alexandria14)
                        .foregroundColor(.mainRed)
                }
                
                if UserPreferences.shared.isCustomerTheme {
                    CustomerMembershipScreen()
                } else {
                    ConsultantMembershipScreen()
                }
            }
            .padding(16)
        }
        .withNavigationHeader(text: "عضويتي")
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
    }
}

#Preview {
    MembershipScreen()
}
