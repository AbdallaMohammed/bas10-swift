import SwiftUI

struct BookmarkScreen: View {
    @State private var selectedTab = 0

    var body: some View {
        VStack(spacing: 0) {
            SlidingTabView(
                selection: $selectedTab,
                tabs: ["المفضلون", "المتابعون"],
                icons: ["icon_heart_fill", "icon_bell_ringing_fill"],
                font: .alexandria14,
                activeAccentColor: colorBasedOnTheme(),
                inactiveAccentColor: .darkGray,
                selectionBarColor: colorBasedOnTheme(),
                selectionBarBackgroundColor: .clear
            )

            if selectedTab == 0 {
                FavoritesTab()
            } else {
                FollowingsTab()
            }
        }
        .padding(.horizontal, 16)
        .withNavigationHeader(text: "قائمتي")
    }
}

#Preview {
    BookmarkScreen()
}
