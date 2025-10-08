import SwiftUI
import Pigeon

struct ProjectsScreen: View {
    @StateObject var counts: Query<String, ConsultantStatistics> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "projects_counts"),
        endpoint: ProfileEndpoints.projectCounts
    )

    @ObservedObject var authenticatedManager = AuthenticationManager.shared

    @State private var selectedTab = 0

    var body: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                Header().padding(.top, 4)

                VStack(spacing: 16) {
                    SlidingTabView(
                        selection: $selectedTab,
                        tabs: UserPreferences.shared.isCustomerTheme
                        ? [
                            "بذوري (\(counts.state.value?.projects_count ?? 0))",
                            "ثماري (\(counts.state.value?.completed_projects_count ?? 0))",
                            "الملغية (\(counts.state.value?.cancelled_projects_count ?? 0))"
                        ]
                        : [
                            "بذوري (\(counts.state.value?.waitings_count ?? 0))",
                            "طلباتي (\(counts.state.value?.invitations_count ?? 0))",
                            "أشجاري (\(counts.state.value?.completed_projects_count ?? 0))",
                            "الملغية (\(counts.state.value?.cancelled_projects_count ?? 0))"
                        ],
                        font: .alexandria14,
                        activeAccentColor: colorBasedOnTheme(),
                        inactiveAccentColor: .darkGray,
                        selectionBarColor: colorBasedOnTheme(),
                        selectionBarBackgroundColor: .clear
                    )

                    if UserPreferences.shared.isCustomerTheme {
                        CustomerProjectsTabs(selectedTab: selectedTab)
                    } else {
                        ConsultantProjectsTabs(selectedTab: selectedTab)
                    }
                }
                .padding(.horizontal, 16)
            }
            .frame(maxHeight: .infinity)
        }.onAppear {
            counts.refetch(request: UserPreferences.shared.getStringUserType())
        }
    }
}

#Preview {
    ProjectsScreen()
}
