import SwiftUI

struct ParticipantVideoView: View {
    private var project: Project
    @ObservedObject private var agoraManager: AgoraManager

    private var uid: UInt
    private var availableFrame: CGRect
    
    public var videoEnabled: Bool {
        agoraManager.enabledVideos.contains(uid)
    }
    
    init(
        project: Project,
        agoraManager: AgoraManager,
        uid: UInt,
        availableFrame: CGRect
    ) {
        self.project = project
        self.agoraManager = agoraManager
        self.uid = uid
        self.availableFrame = availableFrame
    }
    
    var body: some View {
        ParticipantVideoCanvas(
            manager: agoraManager,
            canvasId: .userId(uid),
            canvasProps: .init(
                mirrorMode: .disabled
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .opacity(videoEnabled ? 1 : 0)
        .accessibility(identifier: "callParticipantView")
        .overlay(
            CallParticipantImageView(
                project: project,
                uid: uid
            ) .opacity(videoEnabled ? 0 : 1)
        )
    }
}
