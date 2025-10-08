import SwiftUI

struct MeetingCallContainer: View {
    @StateObject private var agoraManager: AgoraManager
    @StateObject private var extensionViewModel: ExtensionViewModel
    
    private var project: Project
    private var callId: String
    private var userToken: String
    
    public init(
        project: Project,
        callId: String,
        userToken: String,
        callSettings: CallSettings
    ) {
        self.project = project
        self.callId = callId
        self.userToken = userToken
        
        _agoraManager = .init(wrappedValue: .init(
            role: .broadcaster,
            callSettings: callSettings,
            uid: UInt(AuthenticationManager.shared.user?.id ?? 0)
        ))
        
        _extensionViewModel = StateObject(
            wrappedValue: .init(
                duration: project.invitation.duration,
                projectId: project.id,
                callId: project.getCallId() ?? "",
                userId: project.user.id
            )
        )
    }
    
    var body: some View {
        Group {
            if agoraManager.callingStatus == .joined {
                ZStack(alignment: .top) {
                    MeetingCallView(
                        project: project,
                        agoraManager: agoraManager,
                        extensionViewModel: extensionViewModel
                    )
                    
                    ExtensionRequestGroup(
                        project: project,
                        extensionViewModel: extensionViewModel
                    )
                }
            } else {
                ProgressView()
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            guard !agoraManager.joinedCall else { return }
            
            agoraManager.joinChannel(
                channel: callId,
                token: userToken
            )
            
            extensionViewModel.listenToEvents()
        }
        .onDisappear {
            extensionViewModel.leavePusherChannel()
        }
    }
}
