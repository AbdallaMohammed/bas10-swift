import SwiftUI

struct MeetingCallView: View {
    @ObservedObject private var agoraManager: AgoraManager
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    private var project: Project
    
    public init(
        project: Project,
        agoraManager: AgoraManager,
        extensionViewModel: ExtensionViewModel
    ) {
        self.agoraManager = agoraManager
        self.project = project
        self.extensionViewModel = extensionViewModel
    }
    
    var body: some View {
        VStack {
            MeetingTopView(
                project: project,
                agoraManager: agoraManager,
                extensionViewModel: extensionViewModel
            )
            
            GeometryReader { videoFeedProxy in
                ZStack {
                    contentView(videoFeedProxy.frame(in: .global))
                }
            }
            .padding([.leading, .trailing], 8)
            
            RoundMeetingControls(
                project: project,
                agoraManager: agoraManager
            )
        }
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .onAppear {
            UIApplication.shared.isIdleTimerDisabled = true
        }
        .onDisappear {
            UIApplication.shared.isIdleTimerDisabled = false
        }
    }
    
    @ViewBuilder
    private func contentView(_ availableFrame: CGRect) -> some View {
        ParticipantsVideoView(
            project: project,
            agoraManager: agoraManager,
            availableFrame: availableFrame
        )
    }
}
