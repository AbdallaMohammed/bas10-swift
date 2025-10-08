import SwiftUI

struct AuthTypesBottomSheet: View {
    var type: String = "customer"
    @Binding var isSheetPresented: Bool
    let action: (String) -> Void
    
    @State private var smsType: String = "whatsapp"
    
    var body: some View {
        BaseSheetView(title: "أختر طريقة التحقق") {
            VStack(spacing: 24) {
                VStack(spacing: 44) {
                    CheckboxItem(
                        icon: "icon_whatsapp",
                        text: "عبر واتس آب",
                        isChecked: smsType == "whatsapp",
                        type: type,
                        action: { smsType = "whatsapp" }
                    )
                    
                    if RootState.shared.smsAuthEnabled {
                        CheckboxItem(
                            icon: "icon_chat_circle_dots",
                            text: "عبر رسالة نصية",
                            isChecked: smsType == "sms",
                            type: type,
                            action: { smsType = "sms" }
                        )
                    }
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                CustomButton(
                    text: "إستمرار",
                    action: {
                        action(smsType)
                        onClose()
                    },
                    disabled: smsType != "sms" && smsType != "whatsapp",
                    bgColor: colorBasedOnType(type)
                )
                .padding(16)
                .backgroundBasedOnType(type, colors: [.lightPurple, .lightGreen])
            }
        }
    }
    
    private func onClose() {
        isSheetPresented = false
    }
}

#Preview {
    AuthTypesBottomSheet(isSheetPresented: .constant(true), action: { _ in })
}
