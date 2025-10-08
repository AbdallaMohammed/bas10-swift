import SwiftUI

struct CustomButton: View {
    var text: String
    var action: () -> Void
    var disabled: Bool = false
    var bgColor: Color = colorBasedOnTheme()
    var strokeColor: Color = colorBasedOnTheme()
    var textColor: Color = .white
    var isLoading: Bool = false
    var paddingHorizontal: CGFloat = 0
    var paddingVertical: CGFloat = 12
    var isFullWidth: Bool = true
    
    var body: some View {
        Button(action: action) {
            CustomButtonLabel(
                text: text,
                isLoading: isLoading,
                disabled: disabled,
                bgColor: bgColor,
                strokeColor: strokeColor,
                textColor: textColor,
                paddingHorizontal: paddingHorizontal,
                paddingVertical: paddingVertical,
                isFullWidth: isFullWidth
            )
        }
        .disabled(disabled || isLoading)
    }
}

#Preview {
    CustomButton(text: "Preview", action: {}, disabled: false)
        .padding()
}
