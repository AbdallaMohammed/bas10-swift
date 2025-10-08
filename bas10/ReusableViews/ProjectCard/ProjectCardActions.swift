import SwiftUI
import SwiftUIRouter
import AutoResizingSheet

struct ProjectCardActions: View {
    @EnvironmentObject private var navigator: Navigator
    
    let project: Project
    @ObservedObject var invitationViewModel: InvitationViewModel
    let isDefaultDesign: Bool
    
    var consultantUser: ProjectUser
    var onChangeStatus: ((Bool) -> Void)?
    
    @StateObject private var eventsManager = EventStoreManager()
    
    @State private var showCalendarSuccessAlert: Bool = false
    @State private var showCancellationSheet: Bool = false
    
    init(
        project: Project,
        invitationViewModel: InvitationViewModel,
        isDefaultDesign: Bool = true,
        onChangeStatus: ((Bool) -> Void)? = nil
    ) {
        self.project = project
        self.invitationViewModel = invitationViewModel
        self.isDefaultDesign = isDefaultDesign
        
        self.consultantUser = project.getConsultant(AuthenticationManager.shared.user?.id ?? 0)
        self.onChangeStatus = onChangeStatus
    }
    
    var body: some View {
        HStack {
            HStack(spacing: 12) {
                if project.isSelectConsultantsStage() {
                    Button(action: {
                        Task {
                            await invitationViewModel.accept(projectId: project.id)
                        }
                    }, label: {
                        if !invitationViewModel.isLoading {
                            ProjectCardActionButton(
                                iconName: "icon_check_circle_fill",
                                isPrimary: false,
                                isDefaultDesign: isDefaultDesign
                            )
                        } else {
                            ProgressView()
                                .frame(width: 24, height: 24)
                        }
                    }).disabled(invitationViewModel.isLoading)
                } else {
                    Button(action: {
                        navigator.navigate("/call-lobby/"+String(project.id))
                    }, label: {
                        ProjectCardActionButton(
                            iconName: "icon_hourglass_fill",
                            isPrimary: true,
                            isDefaultDesign: isDefaultDesign,
                            text: "قاعة الإنتظار"
                        )
                    })
                    .disabled(!project.isCallReady())
                    .opacity(project.isCallReady() ? 1.0 : 0.7)
                }
                
                NavLink(to: "/chat/"+String(consultantUser.id)) {
                    ProjectCardActionButton(
                        iconName: "icon_chat_fill",
                        isPrimary: false,
                        isDefaultDesign: isDefaultDesign
                    )
                }
                
                Button(action: addEventToCalendar, label: {
                    ProjectCardActionButton(
                        iconName: "icon_calendar_plus_fill",
                        isPrimary: false,
                        isDefaultDesign: isDefaultDesign
                    )
                })
                
                if !project.isCompletedStatus() && !project.isCancelledStatus() {
                    Button(action: {
                        showCancellationSheet = true
                    }, label: {
                        ProjectCardActionButton(
                            iconName: "icon_x_circle_fill",
                            isPrimary: false,
                            isDefaultDesign: isDefaultDesign
                        )
                    })
                }
            }
            .padding(4)
            .backgroundBasedOnTheme()
            .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .autoResizingSheet(isPresented: $showCancellationSheet) {
            CancellationBottomSheet(
                project: project,
                isPresented: $showCancellationSheet,
                invitationViewModel: invitationViewModel,
                onFinish: {
                    onChangeStatus?(false)
                }
            )
        }
        .alert(isPresented: $showCalendarSuccessAlert) {
            Alert(
                title: Text("تنبيه!"),
                message: Text("تم إضافة البذرة ك تذكير ضمن التقويم"),
                dismissButton: .default(Text("موافق"))
            )
        }
    }
    
    private func addEventToCalendar() {
        eventsManager.requestCalendarAccess { granted in
            if granted {
                eventsManager.addEvent(
                    date: project.invitation.start_at.timeStringToDate() ?? Date(),
                    endDate: project.invitation.end_at.timeStringToDate() ?? Date(),
                    title: project.name
                )
            }
            showCalendarSuccessAlert = true
        }
    }
}
