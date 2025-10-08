import SwiftUI

struct ParticipantsVideoView: View {
    var project: Project
    @ObservedObject private var agoraManager: AgoraManager
    var availableFrame: CGRect
    var innerItemSpace: CGFloat = 8
    
    private var itemFrame: CGRect {
        let itemsCount = CGFloat(agoraManager.remoteUsers.count + 2)
        return .init(
            origin: availableFrame.origin,
            size: .init(
                width: availableFrame.width,
                height: (availableFrame.height - ((itemsCount - 1) * innerItemSpace)) / itemsCount
            )
        )
    }
    
    init(
        project: Project,
        agoraManager: AgoraManager,
        availableFrame: CGRect
    ) {
        self.project = project
        self.agoraManager = agoraManager
        self.availableFrame = availableFrame
    }
    
    var body: some View {
        ZStack {
            VStack(spacing: innerItemSpace) {
                if let remoteParticipant = agoraManager.remoteUsers.first {
                    baseParticipantContainer(uid: remoteParticipant)
                }
                
                baseParticipantContainer(uid: agoraManager.localUserId)
            }
        }
    }
    
    @MainActor
    @ViewBuilder
    private func baseParticipantContainer(uid: UInt) -> some View {
        ParticipantVideoView(
            project: project,
            agoraManager: agoraManager,
            uid: uid,
            availableFrame: itemFrame
        )
        .modifier(
            VideoCallParticipantModifier(
                project: project,
                uid: uid
            )
        )
    }
}
