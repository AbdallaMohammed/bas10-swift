import SwiftUI

struct HangUpIconView: View {
    @ObservedObject var agoraManager: AgoraManager
    
    @State private var showConfirmation = false
    
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        Group {
            MeetingActionButton(
                icon: "icon_phone_x_fill",
                iconColor: .white,
                bgColor: .mainRed,
                action: { showConfirmation = true }
            )
        }
        .confirmationDialog("هل أنت متأكد أنك تريد إنهاء الجلسة؟", isPresented: $showConfirmation) {
            Button("تأكيد", role: .destructive) {
                agoraManager.leaveChannel()
                dismiss()
            }
            Button("إلغاء", role: .cancel) {}
        } message: {
            Text("سيتم إغلاق الجلسة ولن تتمكن من التراجع عن هذا القرار لاحقاً")
                .font(.alexandria14)
        }
    }
}
