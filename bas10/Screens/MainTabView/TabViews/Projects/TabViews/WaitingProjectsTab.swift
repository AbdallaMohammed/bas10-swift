import SwiftUI
import Pigeon

struct WaitingProjectsTab: View {
    var body: some View {
        BaseProjectsLayout(
            queryKey: "waiting_projects",
            baseFilter: .init(type: "waiting", userType: "customer"),
            loopView: { project, _ in
                ProjectCardView(project: project)
            },
            emptyView: {
                CenterInScrollView {
                    EmptyState(
                        title: "ليس لديك ثمار في بستانك حاليًا",
                        content: "كل بذرة (أو جلسة) تتمها تنمو لتكون ثمارًا",
                        typeDescription: ""
                    )
                }
            }
        )
    }
}

#Preview {
    WaitingProjectsTab()
}
