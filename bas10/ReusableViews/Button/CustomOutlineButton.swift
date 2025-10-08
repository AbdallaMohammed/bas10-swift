import SwiftUI

struct CustomOutlineButton: View {
    var text: String
    var action: () -> Void
    var disabled: Bool = false
    var isLoading: Bool = false
    var isFullWidth: Bool = true
    
    var body: some View {
        CustomButton(
            text: text,
            action: action,
            disabled: disabled,
            bgColor: .clear,
            strokeColor: .fromHexString("#8E918F"),
            textColor: colorBasedOnTheme(),
            isLoading: isLoading,
            isFullWidth: isFullWidth
        )
    }
}
