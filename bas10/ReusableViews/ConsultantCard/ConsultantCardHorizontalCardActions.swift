import SwiftUI
import SwiftUIRouter
import AutoResizingSheet

struct ConsultantCardHorizontalCardActions: View {
    @EnvironmentObject var navigator: Navigator

    let consultant: Consultant
    let authenticationManager: AuthenticationManager

    @Binding var isDatesSheetPresented: Bool

    var disabled: Bool = false

    @State var requestSchedule: Bool = false

    @StateObject var projectStore = ProjectStore()

    @State private var isDetailsSheetPresented: Bool = false
    @State private var isSuccessSheetPresented: Bool = false

    var body: some View {
        HStack {
            IconButton(
                iconName: "icon_chat_fill",
                iconWidth: 30,
                iconHeight: 30,
                iconColor: .mainPurple,
                disabled: disabled,
                action: navigateToChat
            )

            Spacer()

            IconButton(
                iconName: "icon_calendar_check_fill",
                iconWidth: 30,
                iconHeight: 30,
                iconColor: .mainPurple,
                disabled: disabled,
                action: showDatesSheet
            )

            Spacer()

            IconButton(
                iconName: "icon_phone_fill",
                iconWidth: 30,
                iconHeight: 30,
                iconColor: .fromHexString("#00A838"),
                disabled: disabled || !consultant.is_online,
                action: showDetailsSheet
            )
        }
        .padding(.all, 12)
        .frame(maxWidth: .infinity)
        .background(
            RoundedCorner(radius: 16, corners: [.topRight, .bottomLeft])
                .fill(Color.fromHexString("#E6E1E6"))
        )
        .sheet(isPresented: $isDetailsSheetPresented) {
            ProjectDetailsBottomSheet(
                isPresented: $isDetailsSheetPresented,
                consultantId: consultant.id,
                consultantName: consultant.name,
                specialities: consultant.specialities,
                hasVideoOption: consultant.meeting_preferences.video,
                date: Date.now,
                selectedTime: Date.now.useFormatter(dateFormat: "hh:mm"),
                duration: .constant(10.0),
                cost: consultant.session_cost,
                freeSession: consultant.authorize.free_session,
                onFinish: { project, startAt, endAt in
                    projectStore.project = project
                    projectStore.startAt = startAt
                    projectStore.endAt = endAt

                    isSuccessSheetPresented.toggle()
                }
            )
        }
        .autoResizingSheet(isPresented: $isDatesSheetPresented, configuration: .init(scrollable: false)) {
            ProjectDatesBottomSheet(
                isPresented: $isDatesSheetPresented,
                consultantId: consultant.id,
                consultantName: consultant.name,
                specialities: consultant.specialities,
                categories: consultant.categories,
                hasVideoOption: consultant.meeting_preferences.video,
                consultantCost: consultant.session_cost,
                freeSession: consultant.authorize.free_session,
                onFinish: { project, startAt, endAt, isSchedule in
                    projectStore.project = project
                    projectStore.startAt = startAt
                    projectStore.endAt = endAt

                    requestSchedule = isSchedule
                    isSuccessSheetPresented.toggle()
                }
            )
        }
        .autoResizingSheet(isPresented: $isSuccessSheetPresented, configuration: .init(scrollable: false)) {
            if let project = projectStore.project {
                ProjectSuccessBottomSheet(
                    isPresented: $isSuccessSheetPresented,
                    project: project,
                    startAt: projectStore.startAt,
                    endAt: projectStore.endAt,
                    isRequestSchedule: requestSchedule
                )
            }
        }
    }

    private func navigateToChat() {
        if authenticationManager.canAccessAuthorizedView() {
            navigator.navigate("/chat/"+String(consultant.id))
        } else {
            navigator.navigate("/auth")
        }
    }

    private func showDatesSheet() {
        if authenticationManager.isLoggedIn() {
            if authenticationManager.isProfileCompleted() {
                isDatesSheetPresented.toggle()
            } else {
                navigator.navigate("/complete-profile")
            }
        } else {
            navigator.navigate("/auth")
        }
    }

    private func showDetailsSheet() {
        if authenticationManager.canAccessAuthorizedView() {
            if authenticationManager.isProfileCompleted() {
                isDetailsSheetPresented.toggle()
            } else {
                navigator.navigate("/complete-profile")
            }
        } else {
            navigator.navigate("/auth")
        }
    }
}
