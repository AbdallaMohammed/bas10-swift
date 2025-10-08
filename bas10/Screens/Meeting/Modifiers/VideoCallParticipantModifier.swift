import SwiftUI

struct VideoCallParticipantModifier: ViewModifier {
    var project: Project
    var uid: UInt
    
    var participant: ProjectUser {
        project.getParticipantById(Int(uid))
    }
    
    public func body(content: Content) -> some View {
        content
            .overlay(
                ZStack {
                    VStack {
                        Spacer()
                        HStack {
                            Text(participant.name)
                                .font(.alexandria12)
                                .foregroundColorBasedOnTheme()
                                .padding(.vertical, 8)
                                .padding(.horizontal, 12)
                                .backgroundBasedOnTheme(colors: [.fromHexString("#F6EDFF"), .fromHexString("#ECFFFB")])
                                .clipShape(Capsule())
                            
                            Spacer()
                        }
                        .padding([.leading, .bottom], 4)
                    }
                }
            )
    }
}
