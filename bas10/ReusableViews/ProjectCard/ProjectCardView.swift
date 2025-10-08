import SwiftUI

struct ProjectCardView: View {
    var project: Project
    
    private var onChangeStatus: ((Bool) -> Void)?
    
    private var isDefaultDesign: Bool = false
    private var mainColor: Color = colorBasedOnTheme()
    private var contentColor: Color = .darkGray
    private var secondaryContentColor: Color = .mainGray
    
    private var consultantUser: ProjectUser
    
    @State private var showDetails: Bool = false
    
    @StateObject private var invitationViewModel = InvitationViewModel()
    
    init(project: Project, onChangeStatus: ((Bool) -> Void)? = nil) {
        self.project = project
        self.onChangeStatus = onChangeStatus
        
        self.isDefaultDesign = project.cannotStartMeeting()
        
        self.mainColor = !self.isDefaultDesign ? .white : colorBasedOnTheme()
        self.contentColor = !self.isDefaultDesign ? .white : Color.darkGray
        self.secondaryContentColor = !self.isDefaultDesign ? .white : .mainGray
        
        self.consultantUser = project.getConsultant(AuthenticationManager.shared.user?.id ?? 0)
    }
    
    var body: some View {
        VStack(spacing: 16) {
            HStack(alignment: .top, spacing: 6) {
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        ProjectCardAvatarView(user: consultantUser, size: 56)
                        
                        VStack(alignment: .leading) {
                            Text("\(project.invitation.end_at) - \(project.invitation.start_at)")
                                .font(.alexandria20)
                                .foregroundColor(contentColor)
                            
                            Text(consultantUser.name)
                                .font(.alexandria14)
                                .foregroundColor(secondaryContentColor)
                        }
                    }
                    
                    HStack(spacing: 8) {
                        if let speciality = project.specialities.first {
                            HorizontalSpecialityCard(
                                speciality: speciality,
                                isSelected: .constant(false),
                                iconSize: 18,
                                iconColor: mainColor,
                                paddingHorizontal: 8,
                                paddingVertical: 4,
                                defaultColor: contentColor,
                                borderColor: secondaryContentColor
                            )
                        }
                        
                        if let category = project.categories.first {
                            Text(category.text)
                                .font(.alexandria10)
                                .foregroundColor(isDefaultDesign ? .darkGray : .white)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                ProjectCardTime(project: project, isDefaultDesign: isDefaultDesign)
            }
            
            if showDetails {
                ProjectCardDetailsView(project: project, isDefaultDesign: isDefaultDesign)
            }
            
            HStack(spacing: 0) {
                ProjectCardActions(
                    project: project,
                    invitationViewModel: invitationViewModel,
                    isDefaultDesign: isDefaultDesign,
                    onChangeStatus: onChangeStatus
                )
                
                Button(action: {
                    withAnimation(.spring) {
                        showDetails.toggle()
                    }
                }, label: {
                    Image(showDetails ? "icon_caret_up" : "icon_caret_down")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(mainColor)
                })
            }
        }
        .padding(16)
        .frame(maxWidth: .infinity, alignment: .leading)
        .backgroundBasedOnTheme(colors: !isDefaultDesign ? [.mainPurple, .mainGreen] : [.lightPurple, .lightGreen])
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
        .onChange(of: invitationViewModel.isAccepted) { isAccepted in
            if isAccepted, let onChangeStatus {
                onChangeStatus(isAccepted)
            }
        }
    }
}
