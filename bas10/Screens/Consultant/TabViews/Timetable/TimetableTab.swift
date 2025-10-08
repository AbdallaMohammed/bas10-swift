import SwiftUI
import AutoResizingSheet

struct TimetableTab: View {
    @StateObject private var projectStore = ProjectStore()

    @ObservedObject var scheduleViewModel: ScheduleViewModel
    
    let consultantId: Int
    let consultantName: String
    let specialities: [Speciality]
    let categories: [Category]
    let hasVideoOption: Bool
    let consultantCost: Double
    let freeSession: Bool

    var canBook: Bool = true

    @State var requestSchedule: Bool = false
    @State var selectedDate: Date = Date.now

    @State private var isDetailsSheetPresented: Bool = false
    @State private var isSuccessSheetPresented: Bool = false

    var body: some View {
        VStack(spacing: 22) {
            VStack(spacing: 6) {
                TimetableTabHeader(date: $selectedDate)
                CalendarDaysList(selectedDate: $selectedDate)
            }

            if scheduleViewModel.isLoading {
                ProgressView()
            } else {
                if scheduleViewModel.schedules.isEmpty {
                    ProjectDatesEmptyState()
                } else {
                    ForEach(scheduleViewModel.schedules) { schedule in
                        ScheduleButton(schedule: schedule, action: {
                            if canBook {
                                isDetailsSheetPresented = true
                            }
                        })
                    }
                }
            }
        }
        .onChange(of: selectedDate) { newValue in
            getSchedules()
        }
        .autoResizingSheet(isPresented: $isDetailsSheetPresented, configuration: .init(scrollable: false)) {
            ProjectDatesBottomSheet(
                isPresented: $isDetailsSheetPresented,
                consultantId: consultantId,
                consultantName: consultantName,
                specialities: specialities,
                categories: categories,
                hasVideoOption: hasVideoOption,
                consultantCost: consultantCost,
                freeSession: freeSession,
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
        .onAppear {
            getSchedules()
        }
    }

    private func getSchedules() {
        Task {
            await scheduleViewModel.getSchedules(consultantId: consultantId, date: selectedDate.dateToTimeString("yyyy-MM-dd"))
        }
    }
}
