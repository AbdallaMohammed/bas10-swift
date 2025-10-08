import SwiftUI

struct CheckboxItem: View {
    var icon: String?
    var text: String
    var isChecked: Bool = false
    var type: String?
    var action: () -> Void
    
    private var mainColor: Color {
        if let type {
            return colorBasedOnType(type)
        }
        
        return colorBasedOnTheme()
    }
    
    var body: some View {
        Button(action: action, label: {
            HStack {
                HStack(spacing: 6) {
                    if let icon {
                        Image(icon)
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundColor(isChecked ? mainColor : .darkGray)
                    }
                    
                    Text(text)
                        .font(.alexandria14)
                        .foregroundColor(isChecked ? mainColor : .darkGray)
                }
                Spacer()
                Image(isChecked ? "icon_radio_button_fill" : "icon_radio_button")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .foregroundColor(isChecked ? mainColor : .darkGray)
            }
        })
    }
}
