import SwiftUI
import Pigeon
import Combine

struct BaseProjectsLayout<LopperView: View, EmptyView: View>: View {
    let pollingInterval: Double
    let loopView: (Project, @escaping () -> Void) -> LopperView
    let emptyView: () -> EmptyView
    
    @StateObject private var projects: Query<ProjectFilter, DefaultResponse<[Project]>>
    
    @State private var baseFilter: ProjectFilter
    
    init(
        queryKey: String,
        pollingInterval: Double = 20,
        baseFilter: ProjectFilter,
        loopView: @escaping (Project, @escaping () -> Void) -> LopperView,
        emptyView: @escaping () -> EmptyView
    ) {
        self.pollingInterval = pollingInterval
        self.loopView = loopView
        self.emptyView = emptyView
        self.baseFilter = baseFilter
        
        _projects = StateObject(wrappedValue: PigeonNetworkManager.shared.createQuery(
            key: QueryKey(value: queryKey),
            pollingBehavior: .pollEvery(pollingInterval),
            endpoint: { filter in ProjectEndpoints.list(filter: filter, page: 1) }
        ))
    }
    
    var body: some View {
        VStack(spacing: 16) {
            LoopOrEmptyView(
                items: projects.state.value?.data ?? [],
                loopView: { project, index in
                    loopView(project, doRefetch)
                },
                emptyView: emptyView
            )
        }
        .onAppear {
            doRefetch()
        }
    }
    
    private func doRefetch() {
        projects.refetch(request: baseFilter)
    }
}
