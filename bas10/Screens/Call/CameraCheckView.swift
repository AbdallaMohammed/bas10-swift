import SwiftUI

struct CameraCheckView: View {
    @ObservedObject var viewModel: LobbyViewModel
    
    private var cameraSize: CGFloat {
        if viewModel.participantsCount > 0 {
            return availableSize.height / 2 - 64
        } else {
            return availableSize.height / 2
        }
    }
    
    var callSettings: CallSettings
    var availableSize: CGSize
    
    var body: some View {
        Group {
            if let image = viewModel.viewfinderImage, callSettings.videoOn {
                image
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: availableSize.width, height: cameraSize)
                    .cornerRadius(16)
                    .accessibility(identifier: "cameraCheckView")
            } else {
                ZStack {
                    Rectangle()
                        .fill(colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
                        .frame(width: availableSize.width, height: cameraSize)
                        .cornerRadius(16)
                    if #available(iOS 14.0, *) {
                        CallUserAvatar(imageURL: URL(string: AuthenticationManager.shared.user?.avatar ?? "#")!, size: 80)
                            .accessibility(identifier: "cameraCheckView")
                    }
                }
                .opacity(callSettings.videoOn ? 0 : 1)
                .frame(width: availableSize.width, height: cameraSize)
            }
        }
    }
}
