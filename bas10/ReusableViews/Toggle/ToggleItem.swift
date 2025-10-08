import SwiftUI

struct ToggleItem: View {
    let text: String
    var note: String = ""
    @Binding var isOn: Bool
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 6) {
                Text(text)
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
                
                Text(note)
                    .font(.alexandria10)
                    .foregroundColor(.mainGray)
            }
            
            Spacer()
            
            Toggle("", isOn: $isOn)
                .labelsHidden()
                .tint(colorBasedOnTheme())
        }
    }
}
