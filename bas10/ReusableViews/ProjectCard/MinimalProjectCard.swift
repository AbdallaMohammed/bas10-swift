import SwiftUI

struct MinimalProjectCard: View {
    @State var project: Project
    @State private var showDetails: Bool = false
    
    private var consultantUser: ProjectUser
    
    init(project: Project) {
        self.project = project
        self.consultantUser = project.getConsultant(AuthenticationManager.shared.user?.id ?? 0)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                HStack(spacing: 4) {
                    ProjectCardAvatarView(user: consultantUser, size: 32)
                    
                    Text(consultantUser.name)
                        .font(.alexandria12)
                        .foregroundColor(.darkGray)
                }
                
                Spacer()
                
                HStack(spacing: 12) {
                    Text(project.created_at_formatted)
                        .font(.alexandria10)
                        .foregroundColor(.white)
                        .padding(.vertical, 6)
                        .padding(.horizontal, 8)
                        .background(.green)
                        .clipShape(Capsule())
                    
                    Button(action: {
                        withAnimation(.spring) {
                            showDetails.toggle()
                        }
                    }, label: {
                        HStack(spacing: 8) {
                            if project.isFinalAndNotRatedByMe() {
                                Circle()
                                    .fill(Color.mainRed)
                                    .frame(width: 10, height: 10)
                            }
                            
                            Image(showDetails ? "icon_caret_up" : "icon_caret_down")
                                .resizable()
                                .frame(width: 24, height: 24)
                                .foregroundColorBasedOnTheme()
                        }
                    })
                }
            }
            
            if showDetails {
                MinimalProjectDetailsView(project: project)
            }
        }
        .padding(.vertical, 24)
        .padding(.horizontal, 16)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}
