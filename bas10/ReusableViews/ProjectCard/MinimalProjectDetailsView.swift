import SwiftUI
import SwiftUIRouter

struct MinimalProjectDetailsView: View {
    let project: Project
    
    @EnvironmentObject var navigator: Navigator
    
    @ObservedObject var documentViewModel = DocumentViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                VStack(alignment: .leading, spacing: 8) {
                    Text("\(project.invitation.end_at) - \(project.invitation.start_at)")
                        .font(.alexandria20)
                        .foregroundColor(.darkGray)
                    
                    if let speciality = project.specialities.first {
                        HorizontalSpecialityCard(
                            speciality: speciality,
                            isSelected: .constant(false),
                            iconSize: 18,
                            iconColor: colorBasedOnTheme(),
                            paddingHorizontal: 8,
                            paddingVertical: 4,
                            defaultColor: .darkGray,
                            borderColor: .mainGray
                        )
                    }
                }
                
                Spacer()
                
                ProjectInvitationDateView(invitation: project.invitation)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(project.name)
                    .font(.alexandria16)
                    .foregroundColorBasedOnTheme()
                
                Text(project.description)
                    .font(.alexandria12)
                    .foregroundColor(.mainGray)
            }
            
            if documentViewModel.isLoading {
                ProgressView()
            } else {
                ProjectCardMedia(media: documentViewModel.media)
            }
            
            if project.isCancelledStatus() {
                cancellationReasonBody
            } else {
                ratingBody
            }
            
            if project.isFinalAndNotRatedByMe() {
                needToBeRatedBody
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear {
            Task {
                await documentViewModel.getProjectMedia(projectId: project.id)
            }
        }
    }
    
    var cancellationReasonBody: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) {
                Text("الطرف اللاغي:")
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
                
                Text(project.cancelled_by ?? "")
                    .font(.alexandria12)
                    .foregroundColor((project.cancelled_by_user ?? false) ? .mainPurple : .mainGreen)
            }
            
            if let reason = project.cancellation_reason {
                Text(reason)
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
            }
        }
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .clipShape(RoundedCorner(radius: 16))
    }
    
    var needToBeRatedBody: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("لم يتم تقييم هذه الثمرة بعد. نود معرفة رأيك!")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
                .multilineTextAlignment(.leading)
            
            CustomButton(
                text: "قيّم الآن",
                action: { navigator.navigate("/rating/\(project.id)") }
            )
        }
        .padding(16)
        .frame(maxWidth: .infinity)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .clipShape(RoundedCorner(radius: 16))
    }
    
    var ratingBody: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let rating = project.rating?.item {
                if let communication = rating.communication {
                    RatingItem(text: "جودة الأسلوب والتعامل", count: .constant(communication))
                }
                
                if let quality = rating.quality {
                    RatingItem(text: "الجودة التقنية للجلسة", count: .constant(quality))
                }
                
                if let experience = rating.experience {
                    RatingItem(text: "الخبرة بموضوع الجلسة", count: .constant(experience))
                }
                
                Text(rating.comment)
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
                    .multilineTextAlignment(.leading)
            }
        }
    }
}
