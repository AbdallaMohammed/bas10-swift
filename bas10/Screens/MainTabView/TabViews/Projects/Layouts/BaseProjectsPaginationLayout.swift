import SwiftUI
import Pigeon
import Combine

struct BaseProjectsPaginationLayout<LopperView: View, EmptyView: View>: View {
    let pollingInterval: Double
    let loopView: (Project, @escaping () -> Void) -> LopperView
    let emptyView: () -> EmptyView
    
    @StateObject private var projects: PaginatedQuery<ProjectFilter, OneNumericPaginatedQueryKey, [Project]>
    
    @State private var baseFilter: ProjectFilter
    @State private var loadedProjects: [Project] = []
    @State private var firstPageTimer: AnyCancellable? = nil
    
    init(
        queryKey: String,
        pollingInterval: Double = 10,
        baseFilter: ProjectFilter,
        loopView: @escaping (Project, @escaping () -> Void) -> LopperView,
        emptyView: @escaping () -> EmptyView
    ) {
        self.pollingInterval = pollingInterval
        self.loopView = loopView
        self.emptyView = emptyView
        self.baseFilter = baseFilter
        
        _projects = StateObject(wrappedValue: PigeonNetworkManager.shared.createPaginatedQuery(
            key: QueryKey(value: queryKey),
            endpoint: ProjectEndpoints.list
        ))
    }
    
    var body: some View {
        VStack(spacing: 16) {
            LoopOrEmptyView(
                items: loadedProjects,
                loopView: { project, index in
                    loopView(project, refetchProjects)
                        .onAppear {
                            if index == loadedProjects.count - 1 {
                                loadMoreProjects()
                            }
                        }
                },
                emptyView: emptyView
            )
        }
        .onAppear {
            refetchProjects()
        }
        .onReceive(projects.state.value.publisher) { _ in
            updateLoadedProjects()
        }
    }
    
    private func loadMoreProjects() {
        projects.fetchNextPage()
    }
    
    private func refetchProjects() {
        projects.refetch(request: baseFilter)
        loadedProjects = []
    }
    
    private func updateLoadedProjects() {
        guard let newData = projects.state.value else { return }
        loadedProjects = newData
    }
}
