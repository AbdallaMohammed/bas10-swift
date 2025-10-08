import SwiftUI
import Pigeon

struct StatisticsScreen: View {
    @StateObject var statistics: Query<String, ProfileStatistics> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "profile_statistics"),
        endpoint: ProfileEndpoints.profileStatistics
    )

    @State private var selectedTab = 0

    var tabType: String {
        switch selectedTab {
        case 0:
            return "today"
        case 1:
            return "week"
        case 2:
            return "month"
        case 3:
            return "all_days"
        default:
            return "today"
        }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            Header().padding(.top, 4)

            VStack(spacing: 32) {
                SlidingTabView(
                    selection: $selectedTab,
                    tabs: ["اليوم", "الأسبوع", "الشهر", "كل الأيام"],
                    font: .alexandria14,
                    activeAccentColor: colorBasedOnTheme(),
                    inactiveAccentColor: .darkGray,
                    selectionBarColor: colorBasedOnTheme(),
                    selectionBarBackgroundColor: .clear
                )

                VStack(spacing: 16) {
                    HStack(spacing: 16) {
                        MetricCard(
                            title: "عدد الأشجار",
                            value: String(statistics.state.value?.completed_projects_count ?? 0),
                            bgColor: .mainGreen,
                            contentColor: .white,
                            secondaryColor: .white
                        )

                        MetricCard(
                            title: "متوسط الأزهار",
                            value: "\(statistics.state.value?.average_rating ?? 0)/5",
                            bgColor: .mainGreen,
                            contentColor: .white,
                            secondaryColor: .white
                        )
                    }

                    HStack(spacing: 16) {
                        MetricCard(
                            title: "عدد الدقائق",
                            value: "\(statistics.state.value?.average_meeting_duration ?? 0) دقيقة"
                        )

                        MetricCard(
                            title: "عدد البذور",
                            value: String(statistics.state.value?.projects_count ?? 0)
                        )
                    }

                    HStack(spacing: 16) {
                        MetricCard(
                            title: "عدد الطلبات",
                            value: String(statistics.state.value?.invitations_count ?? 0)
                        )

                        MetricCard(
                            title: "نسبة التمديد",
                            value: "\(statistics.state.value?.extenstion_percentage ?? 0)%"
                        )
                    }

                    HStack(spacing: 16) {
                        MetricCard(
                            title: "نسبة إعادة الحجز",
                            value: "\(statistics.state.value?.recreation_percentage ?? 0)%"
                        )

                        MetricCard(
                            title: "الجلسات الملغاه",
                            value: String(statistics.state.value?.cancelled_projects_count ?? 0)
                        )
                    }

                    HStack(spacing: 16) {
                        MetricCard(
                            title: "نسبة الإلغاء",
                            value: "\(statistics.state.value?.cancellation_rate ?? 0)%"
                        )

                        MetricCard(
                            title: "الإيرادات",
                            value: "\(statistics.state.value?.average_income ?? 0)",
                            hasCurrencySymbol: true
                        )
                    }
                }
            }
            .padding(.horizontal, 16)
        }
        .onChange(of: selectedTab) { _ in
            statistics.refetch(request: tabType)
        }
        .onAppear {
            statistics.refetch(request: tabType)
        }
    }
}

#Preview {
    StatisticsScreen()
}
