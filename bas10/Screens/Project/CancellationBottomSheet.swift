import SwiftUI

struct CancellationBottomSheet: View {
    let project: Project
    let onFinish: () -> Void
    
    @Binding var isPresented: Bool
    
    @State private var selectedTitle: String = ""
    @State private var reason: String = ""
    
    @ObservedObject private var invitationViewModel: InvitationViewModel
    
    @Environment(\.openURL) var openURL
    
    init(
        project: Project,
        isPresented: Binding<Bool>,
        invitationViewModel: InvitationViewModel,
        onFinish: @escaping () -> Void
    ) {
        self.project = project
        _isPresented = isPresented
        self.invitationViewModel = invitationViewModel
        
        self.onFinish = onFinish
    }
    
    var body: some View {
        BaseSheetView(title: "هل  تريد الاعتذار عن البذرة؟") {
            VStack {
                VStack(spacing: 24) {
                    cancellationTitles
                    
                    CustomTextEditor(
                        text: $reason,
                        label: "أسباب أخرى",
                        limit: 350
                    )
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                VStack(spacing: 12) {
                    CustomButton(
                        text: "إرسال الاعتذار",
                        action: onSubmit,
                        disabled: reason.count == 0,
                        isLoading: invitationViewModel.isLoading
                    )
                    
                    Button("سياسة الإلغاء", action: onOpenCancellationPolicy)
                        .font(.alexandria14)
                        .foregroundColorBasedOnTheme()
                }
                .padding(16)
                .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
            }
        }
    }
    
    var cancellationTitles: some View {
        VStack(spacing: 12) {
            CheckboxItem(
                text: "ظروف طارئة",
                isChecked: selectedTitle == "emergency",
                action: { selectedTitle = "emergency" }
            )
            
            CheckboxItem(
                text: "انتفاء الحاجة للجلسة",
                isChecked: selectedTitle == "useless_meeting",
                action: { selectedTitle = "useless_meeting" }
            )
            
            CheckboxItem(
                text: "البستاني/الباذر غير مناسب",
                isChecked: selectedTitle == "wrong_person",
                action: { selectedTitle = "wrong_person" }
            )
            
            CheckboxItem(
                text: "تكلفة الجلسة",
                isChecked: selectedTitle == "meeting_cost",
                action: { selectedTitle = "meeting_cost" }
            )
            
            CheckboxItem(
                text: "إعادة جدولة الجلسة",
                isChecked: selectedTitle == "reschedule",
                action: { selectedTitle = "reschedule" }
            )
        }
    }
    
    func onClose() {
        isPresented = false
    }
    
    func onOpenCancellationPolicy() {
        openURL(URL(string: "https://bas-10.com/terms-and-conditions")!)
    }
    
    func onSubmit() {
        Task {
            await invitationViewModel.reject(projectId: project.id, reasonTitle: selectedTitle, reason: reason)
            onFinish()
            onClose()
        }
    }
}
