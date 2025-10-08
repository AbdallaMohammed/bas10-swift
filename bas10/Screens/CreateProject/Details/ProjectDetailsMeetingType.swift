import SwiftUI

struct ProjectDetailsMeetingType: View {
    @Binding var isVideoType: Bool
    let hasVideoOption: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("اختر نوع البذرة")
                .font(.alexandria14)
                .foregroundColor(.darkGray)

            FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                CapsuleButton(
                    text: "صوت",
                    icon: "icon_microphone_fill",
                    isSelected: !isVideoType,
                    action: {
                        isVideoType = false
                    },
                    spacing: 8,
                    iconSize: 24,
                    iconColor: .mainGray,
                    paddingHorizontal: 16
                )

                if hasVideoOption {
                    CapsuleButton(
                        text: "فيديو",
                        icon: "icon_video_camera_fill",
                        isSelected: isVideoType,
                        action: {
                            isVideoType = true
                        },
                        spacing: 8,
                        iconSize: 24,
                        iconColor: .mainGray,
                        paddingHorizontal: 16
                    )
                }
            }
        }
    }
}
