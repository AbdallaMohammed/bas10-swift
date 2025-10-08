import SwiftUI

struct ExtensionRequestCardButton: View {
    var icon: String
    var action: () -> Void
    var isLoading: Bool = false
    var disabled: Bool = false
    
    var bgColor: Color = .white
    var iconColor: Color = colorBasedOnTheme()
    
    var body: some View {
        Button(action: action, label: {
            if isLoading {
                ProgressView()
                    .frame(width: 22, height: 22)
            } else {
                Image(icon)
                    .resizable()
                    .frame(width: 22, height: 22)
                    .foregroundColor(iconColor)
            }
        })
        .padding(6)
        .background(bgColor)
        .clipShape(Circle())
        .disabled(disabled || isLoading)
    }
}
