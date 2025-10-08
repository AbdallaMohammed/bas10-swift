import SwiftUI

struct ReportBottomSheet: View {
    @Binding var isPresented: Bool

    let userId: Int
    let onFinish: () -> Void
    
    @State private var selectedTitle: String = ""
    @State private var reason: String = ""
    
    @ObservedObject private var consultantViewModel = ConsultantViewModel()
    
    var body: some View {
        BaseSheetView(title: "الإبلاغ عن المستخدم") {
            VStack {
                VStack(spacing: 24) {
                    reportReasons
                    
                    CustomTextEditor(
                        text: $reason,
                        label: "الوصف",
                        limit: 350
                    )
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                VStack(spacing: 12) {
                    CustomButton(
                        text: "إبلاغ",
                        action: onSubmit,
                        disabled: reason.count == 0,
                        isLoading: consultantViewModel.isLoading
                    )
                }
                .padding(16)
                .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
            }
        }
    }
    
    private var reportReasons: some View {
        VStack(spacing: 12) {
            CheckboxItem(
                text: "معلومات غير صحيحة",
                isChecked: selectedTitle == "false_information",
                action: { selectedTitle = "false_information" }
            )
            
            CheckboxItem(
                text: "محتوى غير لائق",
                isChecked: selectedTitle == "inappropriate_content",
                action: { selectedTitle = "inappropriate_content" }
            )
            
            CheckboxItem(
                text: "انتحال شخصية",
                isChecked: selectedTitle == "impersonation",
                action: { selectedTitle = "impersonation" }
            )
            
            CheckboxItem(
                text: "نشاط مشبوه",
                isChecked: selectedTitle == "suspicious_activity",
                action: { selectedTitle = "suspicious_activity" }
            )
            
            CheckboxItem(
                text: "سلوك غير مهني",
                isChecked: selectedTitle == "unprofessional_behavior",
                action: { selectedTitle = "unprofessional_behavior" }
            )
        }
    }
    
    func onClose() {
        isPresented = false
    }
    
    func onSubmit() {
        Task {
            await consultantViewModel.reportConsultant(
                consultantId: userId,
                title: selectedTitle,
                reason: reason
            )
            
            onFinish()
            onClose()
        }
    }
}

