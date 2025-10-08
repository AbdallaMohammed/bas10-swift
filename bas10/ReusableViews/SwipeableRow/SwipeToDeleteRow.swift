import SwiftUI
import AutoResizingSheet

struct SwipeToDeleteRow<ItemView: View>: View {
    let itemView: () -> ItemView
    let onDelete: () -> Void
    
    @State private var isConfirmationSheetPresented: Bool = false
    
    var body: some View {
        SwipeableRow(itemView: itemView, actionsView: {
            HStack(spacing: 8) {
                Button(action: { isConfirmationSheetPresented = true }, label: {
                    Image("icon_trash")
                        .resizable()
                        .frame(width: 32, height: 32)
                        .foregroundColor(.red)
                })
            }
            .autoResizingSheet(isPresented: $isConfirmationSheetPresented, content: {
                DeleteConfirmationRowSheet(
                    isPresented: $isConfirmationSheetPresented,
                    onConfirm: onDelete
                )
            })
        })
    }
}

struct DeleteConfirmationRowSheet: View {
    @Binding var isPresented: Bool
    let onConfirm: () -> Void
    
    var body: some View {
        BaseSheetView(title: "") {
            VStack(spacing: 16) {
                Image("icon_trash")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.red)
                
                VStack(spacing: 8) {
                    Text("هل تريد حذف هذا المحتوى؟")
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                    
                    Text("لن تتمكن من استعادة هذا المحتوى بعد حذفه.")
                        .font(.alexandria14)
                        .foregroundColor(.mainGray)
                }
                
                Spacer()
                
                HStack(spacing: 28) {
                    CustomButton(text: "حذف", action: onConfirm, bgColor: .red, strokeColor: .red)
                    CustomOutlineButton(text: "إلغاء", action: onClose)
                }
                .padding(16)
                .background(Color.whity)
            }
        }
    }
    
    private func onClose() {
        isPresented = false
    }
}
