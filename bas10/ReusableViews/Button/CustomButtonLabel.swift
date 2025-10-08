import SwiftUI

struct CustomButtonLabel: View {
    var text: String
    var isLoading: Bool = false
    var disabled: Bool = false
    var bgColor: Color = colorBasedOnTheme()
    var strokeColor: Color = colorBasedOnTheme()
    var textColor: Color = .white
    var paddingHorizontal: CGFloat = 0
    var paddingVertical: CGFloat = 12
    var isFullWidth: Bool = true
    
    var body: some View {
        VStack {
            if !isLoading {
                Text(text)
                    .font(.alexandria14)
                    .foregroundColor(disabled ? .fromHexString("#aaa6a9") : textColor)
            } else {
                ProgressView()
            }
        }
        .frame(maxWidth: isFullWidth ? .infinity : nil)
        .padding(.vertical, paddingVertical)
        .padding(.horizontal, paddingHorizontal)
        .background(disabled || isLoading ? .fromHexString("#dbd7da") : bgColor)
        .clipShape(Capsule())
        .overlay(
            Capsule()
                .stroke(disabled || isLoading ? .fromHexString("#dbd7da") : strokeColor)
        )
    }
}
