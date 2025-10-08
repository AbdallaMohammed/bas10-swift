import SwiftUI

struct EditExperiencesScreen: View {
    @StateObject var authenticationManager = AuthenticationManager.shared
    
    @StateObject private var completeProfileViewModel = CompleteProfileViewModel()
    
    @State private var experiences: [ExperienceInput] = []
    
    @State private var isFinished: Bool = false
    
    var body: some View {
        VStack {
            VStack(spacing: 16) {
                ConsultantExperiences(experiences: $experiences)
                    
                CustomButton(
                    text: "حفظ التغييرات",
                    action: onSubmit,
                    isLoading: completeProfileViewModel.isLoading
                )
            }
            .padding([.vertical, .horizontal], 16)
        }
        .withNavigationHeader(text: "الخبرات")
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .onAppear {
            if let user = authenticationManager.user {
                if user.experiences?.isEmpty ?? true || user.experiences == nil {
                    experiences = [
                        ExperienceInput(
                            job_title: "", issuer: "", year: ""
                        )
                    ]
                } else {
                    experiences = user.experiences?.map { experience in
                        ExperienceInput(
                            job_title: experience.job_title ?? "",
                            issuer: experience.issuer ?? "",
                            year: experience.year ?? ""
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
                experiences: experiences
            )
            
            isFinished = true
        }
    }
}

#Preview {
    EditExperiencesScreen()
}
