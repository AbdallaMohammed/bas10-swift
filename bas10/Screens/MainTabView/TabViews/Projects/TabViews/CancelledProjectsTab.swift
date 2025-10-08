import SwiftUI
import Pigeon

struct CancelledProjectsTab: View {
    var body: some View {
        BaseProjectsLayout(
            queryKey: "cancelled_projects",
            baseFilter: .init(type: "cancelled", userType: UserPreferences.shared.getStringUserType()),
            loopView: { project, _ in
                MinimalProjectCard(project: project)
            }, emptyView: {
                CenterInScrollView {
                    EmptyState(
                        title: "ليس لديك ثمار تم إلغاؤها",
                        content: "كل بذرة (أو جلسة) يتم إلغاؤها تظهر هنا",
                        typeDescription: ""
                    )
                }
            }
        )
    }
}

#Preview {
    CancelledProjectsTab()
}
