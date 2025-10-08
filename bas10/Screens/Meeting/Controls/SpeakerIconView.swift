import SwiftUI

struct SpeakerIconView: View {
    @ObservedObject var agoraManager: AgoraManager

    var body: some View {
        MeetingActionButton(
            icon: agoraManager.callSettings.speakerOn ? "icon_speaker_high_fill" : "icon_speaker_x_fill",
            iconColor: agoraManager.callSettings.speakerOn ? .white : .darkGray,
            bgColor: agoraManager.callSettings.speakerOn ? colorBasedOnTheme() : .lightGray,
            action: {
                agoraManager.toggleSpeakerphone()
            }
        )
        .accessibility(identifier: "speakerToggle")
    }
}
