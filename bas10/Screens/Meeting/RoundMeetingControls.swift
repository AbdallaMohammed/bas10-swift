import SwiftUI

struct RoundMeetingControls: View {
    let project: Project
    @ObservedObject private var agoraManager: AgoraManager
    
    public init(
        project: Project,
        agoraManager: AgoraManager
    ) {
        self.project = project
        self.agoraManager = agoraManager
    }
    
    var body: some View {
        HStack {
            VideoIconView(
                videoEnabled: project.isVideoMeeting(),
                agoraManager: agoraManager
            )
            MicrophoneIconView(agoraManager: agoraManager)
            SpeakerIconView(agoraManager: agoraManager)
            
            Spacer()
            
            HangUpIconView(agoraManager: agoraManager)
        }
        .padding(.horizontal, 16)
        .padding(.vertical)
        .frame(maxWidth: .infinity)
    }
}
