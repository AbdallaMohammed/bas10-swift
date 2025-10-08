import SwiftUI

struct MeetingTopView: View {
    @ObservedObject var agoraManager: AgoraManager
    @ObservedObject var extensionViewModel: ExtensionViewModel
    
    @State var project: Project
    
    @State private var isFront: Bool = false
    @State private var shouldViewChat: Bool = false
    
    @Environment(\.dismiss) var dismiss
    
    init(
        project: Project,
        agoraManager: AgoraManager,
        extensionViewModel: ExtensionViewModel
    ) {
        self.extensionViewModel = extensionViewModel
        self.agoraManager = agoraManager
        self.project = project
    }
    
    var consultantId: Int {
        project.getConsultant(AuthenticationManager.shared.user?.id ?? 0).id
    }
    
    var body: some View {
        HStack(spacing: 0) {
            HStack(spacing: 8) {                
                Button(action: {
                    agoraManager.switchCamera()
                }, label: {
                    Image("icon_camera_rotate")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(.darkGray)
                })
            }
            
            Spacer()
            
            SessionCountdownTimer(
                extensionViewModel: extensionViewModel,
                onFinish: {
                    agoraManager.leaveChannel()
                    dismiss()
                }
            )
            
            Spacer()
            
            Button(action: {
                shouldViewChat = true
            }, label: {
                Image("icon_chat_circle_dots")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
            })
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .fullScreenCover(isPresented: $shouldViewChat, content: {
            ChatScreen(userId: consultantId, defaultDismiss: false)
        })
    }
}
