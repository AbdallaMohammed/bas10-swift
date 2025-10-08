import SwiftUI

struct EditCertificatesScreen: View {
    @StateObject var authenticationManager = AuthenticationManager.shared

    @StateObject private var completeProfileViewModel = CompleteProfileViewModel()

    @State private var certificates: [CertificateInput] = []
    
    @State private var isFinished: Bool = false

    var body: some View {
        VStack {
            VStack(spacing: 16) {
                ConsultantCertificates(certificates: $certificates)

                CustomButton(
                    text: "حفظ التغييرات",
                    action: onSubmit,
                    isLoading: completeProfileViewModel.isLoading
                )
            }
            .padding([.vertical, .horizontal], 16)
        }
        .withNavigationHeader(text: "الشهادات")
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .onAppear {
            if let user = authenticationManager.user {
                if user.certificates?.isEmpty ?? true || user.certificates == nil {
                    certificates = [
                        CertificateInput(year: "", issuer: "", certificate: "")
                    ]
                } else {
                    certificates = user.certificates?.map { certificate in
                        CertificateInput(
                            year: certificate.year ?? "",
                            issuer: certificate.issuer ?? "",
                            certificate: certificate.certificate ?? ""
                        )
                    } ?? []
                }
            }
        }
        .alert(isPresented: $isFinished) {
            Alert(
                title: Text("تحذير!"),
                message: Text("تم حفظ بياناتك بنجاح"),
                dismissButton: .default(Text("موافق"))
            )
        }
    }

    private func onSubmit() {
        Task {
            await completeProfileViewModel.updateProfile(
                certificates: certificates
            )
            
            isFinished = true
        }
    }
}

#Preview {
    EditCertificatesScreen()
}
