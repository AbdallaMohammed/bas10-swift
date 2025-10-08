import SwiftUI

struct ImageItem: Identifiable {
    let id = UUID()
    let url: URL
}

struct FullScreenImageView: View {
    let imageItem: ImageItem
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack {
                Spacer()
                CustomAsyncImage(
                    url: imageItem.url.absoluteString,
                    defaultIcon: Image(systemName: "photo"),
                    customImage: { image in
                        image
                            .resizable()
                            .scaledToFit()
                            .ignoresSafeArea()
                    }
                )
                Spacer()
            }

            VStack {
                HStack {
                    Spacer()
                    Button(action: {
                        dismiss()
                    }, label: {
                        Image(systemName: "xmark.circle.fill")
                            .resizable()
                            .frame(width: 32, height: 32)
                            .foregroundColor(.white)
                            .padding()
                    })
                }
                Spacer()
            }
        }
    }
}
