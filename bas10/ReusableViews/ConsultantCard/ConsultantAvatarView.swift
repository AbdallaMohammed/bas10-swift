import SwiftUI

struct ConsultantAvatarView: View {
    let consultant: Consultant
    @State private var uiImage: UIImage? = nil
    @State private var isLoading = true
    var radius: CGFloat = 20

    var body: some View {
        Group {
            if let uiImage = uiImage {
                ZStack(alignment: .bottomTrailing) {
                    Image(uiImage: uiImage)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .clipShape(RoundedCorner(radius: radius, corners: [.topLeft, .topRight]))

                    ConsultantCardMeetingPreferences(
                        audioOn: consultant.meeting_preferences.audio,
                        videoOn: consultant.meeting_preferences.video
                    ).offset(x: -8, y: -8)
                }
            } else {
                Image("icon_avatar")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .clipShape(RoundedCorner(radius: radius, corners: [.topLeft, .topRight]))
            }
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            loadImage(from: consultant.avatar)
        }
    }

    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }

        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.uiImage = image
                    self.isLoading = false
                }
            } else {
                DispatchQueue.main.async {
                    self.isLoading = false
                }
            }
        }.resume()
    }
}
