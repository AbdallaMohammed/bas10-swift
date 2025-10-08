import SwiftUI

struct SplashScreen: View {
    var body: some View {
        ZStack {
            Color.lightPurple.ignoresSafeArea(.all)
            VStack {
                Image("icon_logo")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100)
            }
            .padding()
        }
    }
}

#Preview {
    SplashScreen()
}
