import SwiftUI

struct CallParticipantImageView: View {
    private var project: Project
    private let size: CGFloat = 138
    private var uid: UInt
    
    init(project: Project, uid: UInt) {
        self.project = project
        self.uid = uid
    }
    
    private var user: ProjectUser {
        project.getParticipantById(Int(uid))
    }
    
    var body: some View {
        Group {
            CallUserAvatar(imageURL: URL(string: user.avatar), size: size) {
                CircledTitleView(
                    title: user.name,
                    size: size
                )
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
