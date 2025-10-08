import SwiftUI

struct ProjectCardMedia: View {
    var media: [Media]
    var isDefaultDesign: Bool = true
    
    var body: some View {
        VStack(spacing: 8) {
            ForEach(media) { file in
                MediaCard(
                    media: file,
                    isDefaultDesign: isDefaultDesign
                )
            }
        }
    }
}
