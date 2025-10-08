import SwiftUI
import SwiftUIRouter
import AutoResizingSheet
import Toasts

struct ConsultantScreen: View {
    let consultantId: Int

    @EnvironmentObject private var navigator: Navigator

    @ObservedObject var authenticationManager = AuthenticationManager.shared

    @StateObject private var consultantViewModel = ConsultantViewModel()
    @StateObject private var projectStore = ProjectStore()
    @StateObject private var scheduleViewModel = ScheduleViewModel()

    @State private var selectedTab = 0
    @State private var showDropdown = false
    @State private var showShareBottomSheet = false
    @State private var showReportBottomSheet = false
    @State private var showMyProfileAlert = false

    @State private var isDatesSheetPresented: Bool = false
    @State private var isSuccessSheetPresented: Bool = false

    @State private var requestSchedule: Bool = false

    private var isSameUser: Bool {
        authenticationManager.user?.id == consultantId
    }

    @Environment(\.presentToast) var presentToast

    var body: some View {
        ZStack(alignment: .topTrailing) {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        BasicInformation(
                            avatar: consultantViewModel.profile?.avatar,
                            name: consultantViewModel.profile?.name ?? "",
                            venguardMedal: consultantViewModel.profile?.hasVanguardMedal() ?? false,
                            specialities: consultantViewModel.profile?.specialities,
                            categories: consultantViewModel.profile?.categories,
                            isOnline: consultantViewModel.profile?.is_online ?? false,
                            wasOnline: consultantViewModel.profile?.was_online ?? false,
                            audioOn: consultantViewModel.profile?.meeting_preferences.audio ?? true,
                            videoOn: consultantViewModel.profile?.meeting_preferences.video ?? true
                        )

                        HStack(spacing: 16) {
                            SimpleStatisticBox(
                                title: "الأشجار",
                                value: String(consultantViewModel.profile?.projects.completed ?? 0),
                                iconName: "icon_tree_fill",
                                color: .mainGreen,
                                iconSize: 20
                            )
                            SimpleStatisticBox(
                                title: "الأزهار",
                                value: "5/\(String(consultantViewModel.profile?.rating.avg ?? 0))",
                                iconName: "icon_flower_fill",
                                color: .mainPurple,
                                iconSize: 20
                            )
                            SimpleStatisticBox(
                                title: "التمديد",
                                value: "%\(String(consultantViewModel.profile?.projects.extension_percentage ?? 0))",
                                iconName: "icon_tree_fill",
                                color: Color.fromHexString("#808080"),
                                iconSize: 20
                            )
                        }

                        VStack(spacing: 8) {
                            SlidingTabView(
                                selection: $selectedTab,
                                tabs: ["نبذة عني", "جدول المواعيد", "التقييمات"],
                                font: .alexandria14,
                                activeAccentColor: .mainPurple,
                                inactiveAccentColor: .darkGray,
                                selectionBarColor: .mainPurple,
                                selectionBarBackgroundColor: .clear
                            )

                            if let profile = consultantViewModel.profile {
                                if selectedTab == 0 {
                                    BasicInformationTab(
                                        text: profile.bio ?? "-",
                                        venguardMedal: profile.hasVanguardMedal(),
                                        certificates: profile.certificates,
                                        experiences: profile.experiences,
                                        accounts: profile.accounts
                                    )
                                } else if selectedTab == 1 {
                                    TimetableTab(
                                        scheduleViewModel: scheduleViewModel,
                                        consultantId: profile.id,
                                        consultantName: profile.name,
                                        specialities: profile.specialities,
                                        categories: profile.categories,
                                        hasVideoOption: profile.meeting_preferences.video,
                                        consultantCost: profile.session_cost,
                                        freeSession: profile.authorize.free_session,
                                        canBook: !isSameUser
                                    )
                                } else if selectedTab == 2 {
                                    RatesTab(
                                        consultantId: profile.id,
                                        consultantName: profile.name,
                                        rating: profile.rating,
                                        completedProjectsCount: profile.projects.completed
                                    )
                                }
                            }
                        }
                    }
                    .padding(.vertical, 8)
                }
                .padding(.horizontal, 16)

                if UserPreferences.shared.isCustomerTheme {
                    HStack(alignment: .center, spacing: 24) {
                        CustomButton(
                            text: scheduleViewModel.schedules.isEmpty ? "طلب موعد" : "بستن الآن!",
                            action: onCreateProjectClick
                        )
                        
                        if let profile = consultantViewModel.profile, profile.authorize.free_session != true {
                            styledPrice(
                                "\(String(consultantViewModel.profile?.session_cost ?? 10))",
                                numberFont: .alexandria16,
                                color: .mainPurple
                            )
                        } else {
                            Text("مجاناً")
                                .font(.alexandria16)
                                .foregroundColor(.mainPurple)
                        }
                    }
                    .padding(16)
                    .background(Color.fromHexString("#FDF8FD"))
                }
            }

            if showDropdown {
                Color.black.opacity(0.1).ignoresSafeArea(.all).onTapGesture {
                    showDropdown.toggle()
                }

                ActionsDropdownMenu(
                    isDropdownPresented: $showDropdown,
                    isReportSheetPresented: $showReportBottomSheet,
                    isShareSheetPresented: $showShareBottomSheet
                )
                .padding(.horizontal, 16)
            }
        }
        .if(consultantViewModel.isLoading) { _ in
            ProgressView()
                .frame(maxHeight: .infinity)
        }
        .withNavigationHeader(
            items: {
                Group {
                    if !isSameUser {
                        actionButtons
                    }
                }
            },
            showItems: true
        )
        .autoResizingSheet(isPresented: $showShareBottomSheet) {
            ShareBottomSheet(
                consultantSlug: consultantViewModel.profile?.slug ?? "",
                consultantAvatar: consultantViewModel.profile?.avatar ?? "",
                consultantName: consultantViewModel.profile?.name ?? "",
                isPresented: $showShareBottomSheet
            )
        }
        .autoResizingSheet(isPresented: $showReportBottomSheet) {
            ReportBottomSheet(
                isPresented: $showReportBottomSheet,
                userId: consultantViewModel.profile?.id ?? 0,
                onFinish: {
                    presentToast(ToastValue(
                        icon: Image(systemName: "checkmark.circle"),
                        message: "تم تقديم البلاغ عن البستاني بنجاح"
                    ))
                }
            )
        }
        .autoResizingSheet(isPresented: $isDatesSheetPresented, configuration: .init(scrollable: false)) {
            if let consultant = consultantViewModel.profile {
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
        .alert(isPresented: $showMyProfileAlert) {
            Alert(
                title: Text("عفواً!"),
                message: Text("هل أنت متأكد من رغبتك في استشارة نفسك؟"),
                dismissButton: .default(Text("حسناً!"))
            )
        }
        .onAppear {
            Task {
                await consultantViewModel.getConsultant(consultantId: consultantId)
            }
        }
    }

    var actionButtons: some View {
        HStack(spacing: 12) {
            if let profile = consultantViewModel.profile {
                ConsultantFavoriteButtonView(
                    consultantId: consultantId,
                    isFavorited: profile.is_favorited,
                    iconSize: 24,
                    inactiveColor: .darkGray,
                    showText: false
                )
            } else {
                ProgressView()
                    .frame(width: 24, height: 24)
            }

            NavLink(to: "/chat/"+String(consultantId)) {
                Image("icon_chat_circle_dots")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
            }

            Button(
                action: {
                    withAnimation(.spring) {
                        showDropdown.toggle()
                    }
                },
                label: {
                    Image("icon_dots_three_vertical")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(.darkGray)
                }
            )
        }
    }

    private func onCreateProjectClick() {
        if authenticationManager.isAuthenticated {
            if authenticationManager.user?.id == consultantViewModel.profile?.id {
                showMyProfileAlert.toggle()
            } else {
                if authenticationManager.user?.completed_profile == true {
                    isDatesSheetPresented.toggle()
                } else {
                    navigator.navigate("/complete-profile")
                }
            }
        } else {
            navigator.navigate("/auth")
        }
    }
}

#Preview {
    ConsultantScreen(consultantId: 8)
}
