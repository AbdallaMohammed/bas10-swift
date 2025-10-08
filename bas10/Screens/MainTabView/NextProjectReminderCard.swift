import SwiftUI

struct NextProjectReminderCard: View {
    let project: Project
    let authenticationManager: AuthenticationManager
    let color: String
    
    var body: some View {
        HStack(spacing: 8) {
            ProjectCardAvatarView(
                user: project.getConsultant(authenticationManager.user?.id ?? 0),
                size: 40
            )
            
            Text(project.name)
                .font(.alexandria12)
                .foregroundColor(.white)
            
            Spacer()
            
            Text(project.accepted_request?.remaining_formatted ?? "")
                .font(.alexandria12)
                .foregroundColor(.white)
        }
        .padding(8)
        .background(
            color == "primary"
            ? colorBasedOnTheme()
            : (color == "orange" ? .fromHexString("#FF4500") : .fromHexString("#DE3730"))
        )
        .clipShape(Capsule())
    }
}
