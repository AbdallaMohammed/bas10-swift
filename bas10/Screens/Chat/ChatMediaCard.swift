import SwiftUI

struct ChatMediaCard: View {
    let attachments: [Media]
    
    @State private var selectedImageItem: ImageItem?
    
    var body: some View {
        ForEach(attachments) { attachment in
            if let attachmentUrl = URL(string: attachment.url) {
                Button(action: {
                    selectedImageItem = ImageItem(url: attachmentUrl)
                }, label: {
                    CustomAsyncImage(
                        url: attachment.url,
                        defaultIcon: Image(systemName: "photo"),
                        customImage: { image in
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 80)
                                .clipped()
                                .cornerRadius(8)
                        }
                    )
                }).buttonStyle(PlainButtonStyle())
            }
        }
        .fullScreenCover(item: $selectedImageItem) { imageItem in
            FullScreenImageView(imageItem: imageItem)
        }
    }
}
