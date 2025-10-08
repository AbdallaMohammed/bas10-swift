import SwiftUI

struct ConsultantCardMeetingPreferences: View {
    let audioOn: Bool
    let videoOn: Bool
    
    var body: some View {
        HStack(spacing: 6) {
            if audioOn {
                Image("icon_microphone_fill")
                    .resizable()
                    .frame(width: 14, height: 14)
                    .foregroundColorBasedOnTheme()
            }
            
            if videoOn {
                Image("icon_video_camera_fill")
                    .resizable()
                    .frame(width: 14, height: 14)
                    .foregroundColorBasedOnTheme()
            }
        }
        .padding(6)
        .background(Color.white.opacity(0.84))
        .clipShape(Capsule())
    }
}
