import SwiftUI
import SwiftUIRouter
import CachedAsyncImage

struct AvatarView: View {
    var image: Image?
    var destination: String? = nil
    var url: String?
    let placeholder: Image
    let size: CGFloat
    var bgColor: Color = colorBasedOnTheme()

    @State private var loadedImage: Image?

    var body: some View {
        if let destination {
            NavLink(to: destination) {
                groupView
            }
        } else {
            groupView
        }
    }
    
    var groupView: some View {
        Group {
            if let image = image {
                image
                    .resizable()
                    .scaledToFill()
            } else if let url = url {
                CachedAsyncImage(url: URL(string: url)) { phase in
                    switch phase {
                    case .success(let image):
                        image
                            .resizable()
                            .scaledToFill()
                    case .failure:
                        placeholder
                            .resizable()
                            .scaledToFill()
                            .foregroundColor(bgColor)
                    default:
                        placeholder
                            .resizable()
                            .scaledToFill()
                            .foregroundColor(bgColor)
                    }
                }
            } else {
                placeholder
                    .resizable()
                    .scaledToFill()
                    .foregroundColor(bgColor)
            }
        }
        .frame(width: size, height: size)
        .clipShape(Circle())
        .overlay(Circle().stroke(bgColor, lineWidth: 1))
    }
}
