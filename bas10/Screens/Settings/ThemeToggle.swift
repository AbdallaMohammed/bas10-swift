import SwiftUI

struct ThemeToggle: View {
    @Binding var isConsultantTheme: Bool
    
    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            Text("باذر")
                .font(.alexandria14)
                .foregroundStyle(isConsultantTheme ? Color.mainGray : Color.mainPurple)
            
            Toggle("", isOn: $isConsultantTheme)
                .labelsHidden()
                .tint(.mainGreen)
            
            Text("بستاني")
                .font(.alexandria14)
                .foregroundStyle(isConsultantTheme ? Color.mainGreen : Color.mainGray)
        }
    }
}

#Preview {
    ThemeToggle(isConsultantTheme: .constant(true))
}
