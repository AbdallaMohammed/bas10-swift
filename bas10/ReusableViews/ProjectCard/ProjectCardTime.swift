import SwiftUI

struct ProjectCardTime: View {
    var project: Project
    var isDefaultDesign: Bool
    
    var remainingHours: Int {
        project.getRemainingHours()
    }
    
    var body: some View {
        VStack(spacing: 8) {
            if !project.isCompletedStatus(), let remainingLocaled = project.accepted_request?.remaining_formatted {
                Text(remainingLocaled)
                    .font(.alexandria10)
                    .foregroundColor(.white)
                    .padding(.vertical, 6)
                    .padding(.horizontal, 8)
                    .background(remainingHours <= 1 ? .red : .green)
                    .clipShape(Capsule())
            }
            
            if project.isCompletedStatus() || project.isSelectConsultantsStage() {
                Text(project.created_at_formatted)
                    .font(.alexandria10)
                    .foregroundColor(.white)
                    .padding(.vertical, 6)
                    .padding(.horizontal, 8)
                    .background(.green)
                    .clipShape(Capsule())
            }
            
            ProjectInvitationDateView(
                invitation: project.invitation,
                isDefaultDesign: isDefaultDesign
            )
        }
    }
}
