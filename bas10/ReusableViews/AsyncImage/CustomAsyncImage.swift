import SwiftUI
import CachedAsyncImage

struct CustomAsyncImage<DefaultIcon: View, CustomImage: View>: View {
    var url: String
    var defaultIcon: DefaultIcon
    var customImage: (_ image: Image) -> CustomImage
    
    var body: some View {
        if url.isEmpty {
            defaultIcon
        } else {
            CachedAsyncImage(url: URL(string: url)) { phase in
                switch phase {
                case .failure:
                    defaultIcon
                case .success(let image):
                    customImage(image)
                default:
                    ProgressView()
                }
            }
        }
    }
}

#Preview {
    CustomAsyncImage(
        url: "",
        defaultIcon: Image(systemName: "photo"),
        customImage: { image in image }
    )
}
