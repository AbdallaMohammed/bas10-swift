import SwiftUI

struct GenderCheckboxView: View {
    var type: String = "customer"
    @Binding var selectedKey: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("الجنس")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            HStack(spacing: 16) {
                GenderCheckboxItem(
                    icon: UserPreferences.shared.isCustomerTheme ? "icon_man_fill" : "icon_man_green",
                    title: "ذكر",
                    isSelected: Binding(
                        get: { return selectedKey == "male" },
                        set: { _ in selectedKey = "male" }
                    )
                )
                
                GenderCheckboxItem(
                    icon: UserPreferences.shared.isCustomerTheme ? "icon_female_fill" : "icon_female_green",
                    title: "أنثى",
                    isSelected: Binding(
                        get: { return selectedKey == "female" },
                        set: { _ in selectedKey = "female" }
                    )
                )
            }
        }
    }
}
