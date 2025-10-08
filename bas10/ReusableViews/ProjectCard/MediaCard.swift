import SwiftUI

struct MediaCard: View {
    var media: Media
    var isDefaultDesign: Bool = true
    
    var body: some View {
        HStack(spacing: 8) {
            Image(media.type == "audio" ? "icon_microphone_fill" : "icon_file_fill")
                .resizable()
                .frame(width: 24, height: 24)
                .foregroundColorBasedOnTheme(colors: isDefaultDesign ? [.mainPurple, .mainGreen] : [.white, .white])
            
            Text(media.name)
                .font(.alexandria14)
                .foregroundColor(isDefaultDesign ? .darkGray : .white)
                .lineLimit(1)
            
            Spacer()
            
            Button(action: {
                if let url = URL(string: media.url), UIApplication.shared.canOpenURL(url) {
                    UIApplication.shared.open(url)
                } else {
                    print("Invalid URL")
                }
            }, label: {
                Image("icon_eye_fill")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .foregroundColor(.white)
            })
            .frame(width: 34, height: 34)
            .backgroundBasedOnTheme()
            .clipShape(Circle())
        }
        .padding(.vertical, 18)
        .padding(.horizontal, 16)
        .overlay(Capsule().stroke(isDefaultDesign ? Color.fromHexString("#938F94") : Color.white, lineWidth: 1))
    }
}
