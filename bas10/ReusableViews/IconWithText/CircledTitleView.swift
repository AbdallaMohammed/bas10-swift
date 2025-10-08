import SwiftUI

struct CircledTitleView: View {
    var title: String
    var size: CGFloat = 172
    
    var body: some View {
        ZStack {
            Circle()
                .foregroundColorBasedOnTheme(colors: [.lightPurple, .lightGreen])
            Text(title)
                .foregroundColor(.white)
                .font(.alexandria14)
                .minimumScaleFactor(0.4)
                .padding()
        }
        .frame(maxWidth: size, maxHeight: size)
    }
}
