import SwiftUI

struct MicrophoneIconView: View {
    @ObservedObject var agoraManager: AgoraManager

    var body: some View {
        MeetingActionButton(
            icon: agoraManager.callSettings.audioOn ? "icon_microphone_fill" : "icon_microphone_slash_fill",
            iconColor: agoraManager.callSettings.audioOn ? .white : .darkGray,
            bgColor: agoraManager.callSettings.audioOn ? colorBasedOnTheme() : .lightGray,
            action: {
                agoraManager.toggleMicrophoneEnabled()
            }
        )
        .accessibility(identifier: "microphoneToggle")
    }
}
