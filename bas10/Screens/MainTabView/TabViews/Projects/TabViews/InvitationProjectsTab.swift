import SwiftUI
import Pigeon
import Toasts

struct InvitationProjectsTab: View {
    @Environment(\.presentToast) var presentToast

    var body: some View {
        BaseProjectsLayout(
            queryKey: "invitations_projects",
            baseFilter: .init(type: "invitations", userType: "consultant"),
            loopView: { project, refetch in
                ProjectCardView(
                    project: project,
                    onChangeStatus: { _ in
                        refetch()
                        presentToast(ToastValue(
                            icon: Image(systemName: "checkmark.circle"),
                            message: "اصبحت البذرة في إنتظارك"
                        ))
                    }
                )
            }, emptyView: {
                CenterInScrollView {
                    EmptyState(
                        title: "ليس لديك طلبات في بستانك حاليًا",
                        content: "عزز حضورك بمشاركة ملفك الشخصي وابدأ في استقبال الطلبات.",
                        typeDescription: "هي طلبات واردة إليك خارج الأوقات التي جدولتها."
                    )
                }
            }
        )
    }
}

#Preview {
    InvitationProjectsTab()
}
