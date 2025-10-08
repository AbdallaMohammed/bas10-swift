import SwiftUI
import Pigeon

struct SeedingProjectsTab: View {
    var body: some View {
        BaseProjectsLayout(
            queryKey: "seeding_projects",
            baseFilter: .init(type: "seeding", userType: "consultant"),
            loopView: { project, _ in
                ProjectCardView(project: project)
            }, emptyView: {
                CenterInScrollView {
                    EmptyState(
                        title: "ليس لديك بذور في بستانك حاليًا",
                        content: "عزز حضورك بمشاركة ملفك الشخصي وابدأ في استقبال الطلبات.",
                        typeDescription: "هي طلب الجلسة الذي وافقت عليه (بناء على مواعيدك المتاحة)"
                    )
                }
            }
        )
    }
}

#Preview {
    SeedingProjectsTab()
}
