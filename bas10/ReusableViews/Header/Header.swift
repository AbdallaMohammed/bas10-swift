import SwiftUI
import SwiftUIRouter

struct Header: View {
    @ObservedObject var authenticationManager = AuthenticationManager.shared

    private var avatarRoutePath: String {
        authenticationManager.isAuthenticated
            ? "/settings"
            : "/auth"
    }

    var body: some View {
        ZStack(alignment: .leading) {
            HStack(alignment: .center, spacing: 0) {
                Image("icon_logo")
                    .resizable()
                    .frame(width: 55, height: 40)

                Spacer()

                HStack(spacing: 12) {
                    if UserPreferences.shared.isCustomerTheme {
                        favoritesButton
                    }

                    if authenticationManager.isAuthenticated {
                        notificationButton
                    }

                    AvatarView(
                        destination: avatarRoutePath,
                        url: authenticationManager.isAuthenticated ? authenticationManager.user?.avatar : nil,
                        placeholder: Image(systemName: "person.circle.fill"),
                        size: 40,
                        bgColor: colorBasedOnTheme()
                    )
                }
            }
            .padding(.horizontal, 16)
            .padding(.bottom, 8)
        }
    }

    var notificationButton: some View {
        NavLink(to: "/notifications") {
            ZStack {
                Image("icon_bell")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)

                if authenticationManager.unreadNotificationsCount > 0{
                    Circle()
                        .fill(Color.mainRed)
                        .frame(width: 15, height: 15)
                        .overlay(
                            Circle()
                                .stroke(Color.white, lineWidth: 2)
                        )
                        .overlay(
                            Text("\(authenticationManager.unreadNotificationsCount)")
                                .font(.alexandria10)
                                .foregroundColor(.white)
                        )
                        .offset(x: -8, y: -8)
                }
            }
        }
    }

    var favoritesButton: some View {
        NavLink(to: "/bookmark") {
            Image("icon_bookmark")
                .resizable()
                .frame(width: 24, height: 24)
                .foregroundColor(.darkGray)
        }
    }
}

#Preview {
    Header()
}
