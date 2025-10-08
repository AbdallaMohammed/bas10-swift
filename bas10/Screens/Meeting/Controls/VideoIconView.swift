import SwiftUI

struct VideoIconView: View {
    let videoEnabled: Bool
    @ObservedObject var agoraManager: AgoraManager
    
    private var videoOn: Bool {
        agoraManager.callSettings.videoOn
    }
    
    private var activeIconColor: Color {
        videoOn ? .white : .darkGray
    }
    
    private var activeBgColor: Color {
        videoOn ? colorBasedOnTheme() : .lightGray
    }
    
    private var iconPath: String {
        videoOn ? "icon_video_camera_fill" : "icon_video_camera_slash"
    }
    
    public var body: some View {
        MeetingActionButton(
            icon: videoEnabled ? iconPath : "icon_video_camera_fill",
            iconColor: videoEnabled ? activeIconColor : .fromHexString("#a8a6a8"),
            bgColor: videoEnabled ? activeBgColor : .fromHexString("#dbd7da"),
            action: {
                agoraManager.toggleCameraEnabled()
            }
        )
        .disabled(!videoEnabled)
        .accessibility(identifier: "cameraToggle")
    }
}
