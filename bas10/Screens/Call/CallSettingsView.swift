import SwiftUI

struct CallSettingsView: View {
    var isLoading = false
    
    @Binding var callSettings: CallSettings
    @Binding var participantsCount: Int
    var onJoinCallTap: () -> Void

    var body: some View {
        HStack(spacing: 18) {
            MeetingActionButton(
                icon: callSettings.audioOn ? "icon_microphone_fill" : "icon_microphone_slash_fill",
                iconColor: callSettings.audioOn ? .white : .darkGray,
                bgColor: callSettings.audioOn ? colorBasedOnTheme() : .lightGray,
                action: enableAudio
            )
            .layoutPriority(1)

            CustomButton(
                text: "بستن",
                action: onJoinCallTap,
                disabled: participantsCount == 0,
                isLoading: isLoading
            )
            .layoutPriority(2)

            MeetingActionButton(
                icon: callSettings.videoOn ? "icon_video_camera_fill" : "icon_video_camera_slash",
                iconColor: callSettings.videoOn ? .white : .darkGray,
                bgColor: callSettings.videoOn ? colorBasedOnTheme() : .lightGray,
                action: enableVideo
            )
            .layoutPriority(1)
        }
    }

    private func enableAudio() {
        callSettings = CallSettings(
            audioOn: !callSettings.audioOn,
            videoOn: callSettings.videoOn
        )
    }

    private func enableVideo() {
        callSettings = CallSettings(
            audioOn: callSettings.audioOn,
            videoOn: !callSettings.videoOn
        )
    }
}
