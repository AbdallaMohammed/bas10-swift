import SwiftUI
import SwiftUIRouter
import Combine
import AutoResizingSheet

struct RatingScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    let projectId: Int
    
    @StateObject var projectViewModel = ProjectViewModel()
    @StateObject var ratingViewModel = RatingViewModel()
    
    @State private var communication: Int = 0
    @State private var quality: Int = 0
    @State private var experience: Int = 0
    @State private var comment: String = ""
    
    @State private var showSuccessSheet: Bool = false
    
    var body: some View {
        VStack {
            VStack(spacing: 24) {
                VStack(spacing: 16) {
                    RatingItem(
                        text: "جودة الأسلوب والتعامل",
                        count: $communication,
                        isInteractive: true,
                        iconSize: 24
                    )
                    
                    if UserPreferences.shared.isCustomerTheme {
                        RatingItem(
                            text: "الجودة التقنية للجلسة",
                            count: $quality,
                            isInteractive: true,
                            iconSize: 24
                        )
                        RatingItem(
                            text: "الخبرة بموضوع الجلسة",
                            count: $experience,
                            isInteractive: true,
                            iconSize: 24
                        )
                    }
                }
                
                CustomTextEditor(
                    text: $comment,
                    label: "تقييمك للجلسة",
                    limit: 300
                )
            }
            .padding(16)
            
            Spacer()
            
            HStack {
                CustomButton(
                    text: "تأكيد وإرسال",
                    action: onSubmit,
                    disabled: comment.count == 0 && projectViewModel.item != nil,
                    isLoading: ratingViewModel.isLoading
                )
            }
            .padding(16)
        }
        .withNavigationHeader(text: "تقييم البذرة")
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .onAppear {
            Task {
                await projectViewModel.getProject(projectId: projectId)
            }
        }
        .autoResizingSheet(isPresented: $showSuccessSheet) {
            RatingSuccessSheet(isPresented: $showSuccessSheet)
                .onDisappear {
                    navigator.goBack()
                }
        }
    }
    
    private func onSubmit() {
        Task {
            if let project = projectViewModel.item {
                await ratingViewModel.rateProject(
                    projectId: projectId,
                    requestId: project.accepted_request?.id ?? 0,
                    comment: comment,
                    communication: communication,
                    quality: quality,
                    experience: experience
                )
                
                showSuccessSheet.toggle()
            }
        }
    }
}

#Preview {
    RatingScreen(projectId: 402)
}
