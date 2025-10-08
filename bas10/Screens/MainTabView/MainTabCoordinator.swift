import SwiftUI
import SwiftUIRouter
import Pigeon

struct MainTabCoordinator: View {
    @EnvironmentObject private var navigator: Navigator
    @EnvironmentObject var routeInformation: RouteInformation
    
    @StateObject var viewModel = MainTabViewModel()
    @StateObject var nextProject: Query<String, DefaultResponseWithColor<Project?>> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "next_project"),
        endpoint: ProjectEndpoints.next
    )
    
    @ObservedObject var authenticationManager = AuthenticationManager.shared
    
    private var availableTabs: [Tab] {
        UserPreferences.shared.isCustomerTheme
            ? [.home, .search, .projects, .messages, .wallet]
            : [.projects, .statistics, .available, .messages, .wallet]
    }

    var body: some View {
        VStack(spacing: 0) {
            if authenticationManager.isAuthenticated,
               let project = nextProject.state.value?.data,
               let color = nextProject.state.value?.color {
                NextProjectReminderCard(
                    project: project,
                    authenticationManager: authenticationManager,
                    color: color
                )
                .padding([.bottom, .horizontal], 16)
                .onTapGesture {
                    navigator.navigate("/home/projects")
                }
            }
            
            TabRoutes()
            
            CustomTabView(
                tabSelection: $viewModel.selectedTab,
                availableTabs: availableTabs,
                authenticationManager: authenticationManager
            )
        }
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .onAppear {
            // handleTabChange(to: availableTabs[0])
            if authenticationManager.isAuthenticated {
                nextProject.refetch(request: UserPreferences.shared.getStringUserType())
            }
        }
        .onChange(of: viewModel.selectedTab) { newTab in
            handleTabChange(to: newTab)
        }
    }
    
    private func handleTabChange(to newTab: Tab) {
        if newTab.authorized && !authenticationManager.isAuthenticated {
            navigator.navigate("/auth")
        } else {
            navigator.navigate("/home"+newTab.routePath)
        }
    }
}

#Preview {
    MainTabCoordinator()
}
