import SwiftUI
import SwiftUIRouter

struct ProjectCardAvatarView: View {
    let user: ProjectUser
    var size: CGFloat = 32
    
    private var destination: String {
        if user.type == "consultant" {
            return "/consultants/"+String(user.id)
        }
        return "/customers/"+String(user.id)
    }

    var body: some View {        
        NavLink(to: destination) {
            AvatarView(
                url: user.avatar,
                placeholder: Image("icon_avatar"),
                size: size,
                bgColor: .clear
            )
        }
    }
}
