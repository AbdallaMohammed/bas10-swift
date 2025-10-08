import SwiftUI
import SwiftUIRouter

struct TabRoutes: View {
    var body: some View {
        Group {
            Route("consultants", content: HomeScreen())
            Route("search", content: SearchScreen())
            
            Route("projects", content: ProjectsScreen())
            Route("statistics", content: StatisticsScreen())
            
            Route("messages", content: MessagesScreen())
            Route("wallet", content: WalletScreen())
        }
    }
}

#Preview {
    TabRoutes()
}
