import SwiftUI

struct NotificationSettingItem: View {
    var name: String
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            Text(name)
                .font(.alexandria12)
                .foregroundStyle(Color.darkGray)
            Spacer()
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(colorBasedOnTheme())
        }
    }
}

#Preview {
    NotificationSettingItem(name: "Timtable Reminder", isOn: .constant(false))
}
