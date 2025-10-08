import SwiftUI
import Pigeon

struct CompletedProjectsTab: View {
    var body: some View {
        BaseProjectsLayout(
            queryKey: "completed_projects",
            baseFilter: .init(type: "completed", userType: UserPreferences.shared.getStringUserType()),
            loopView: { project, _ in
                MinimalProjectCard(project: project)
            }, emptyView: {
                CenterInScrollView {
                    VStack {
                        if UserPreferences.shared.isConsultantTheme {
                            EmptyState(
                                title: "ليس لديك أشجار في بستانك حاليًا",
                                content: "عزز حضورك بمشاركة ملفك الشخصي وابدأ في استقبال الطلبات.",
                                typeDescription: "هي الجلسات التي قمت بإتمامها.",
                                icon: "icon_tree_custom_v2"
                            )
                        } else {
                            EmptyState(
                                title: "ليس لديك ثمار في بستانك حاليًا",
                                content: "كل بذرة (أو جلسة) تتمها تنمو لتكون ثمارًا",
                                typeDescription: ""
                            )
                        }
                    }
                }
            }
        )
    }
}

#Preview {
    CompletedProjectsTab()
}
