import SwiftUI
import AutoResizingSheet

struct ProjectDatesBottomSheet: View {
    @Binding var isPresented: Bool

    let consultantId: Int
    let consultantName: String
    let specialities: [Speciality]
    let categories: [Category]
    let hasVideoOption: Bool
    let consultantCost: Double
    let freeSession: Bool

    var requestSchedule: Bool = false
    var onFinish: (Project, Date, Date, Bool) -> Void = { _, _, _, _ in }
    var authenticationManager = AuthenticationManager.shared

    @StateObject private var scheduleViewModel = ScheduleViewModel()

    @State private var isDetailsSheetPresented: Bool = false
    @State private var showRequestScheduleContainer: Bool = false

    @State private var selectedDate: Date = Date.now
    @State private var selectedSchedule: Schedule? = nil
    @State private var selectedTime: String = ""

    @State private var duration: Double = 10

    var body: some View {
        BaseSheetView(title: "الوقت والمدة") {
            VStack(spacing: 26) {
                ProjectFreeSessionLabel()
                
                VStack(spacing: 16) {
                    RoundedCalendarDaysList(selectedDate: $selectedDate)
                    
                    VStack(spacing: 16) {
                        if scheduleViewModel.isLoading {
                            ProgressView()
                        } else {
                            if showRequestScheduleContainer {
                                RequestScheduleView(
                                    duration: $duration,
                                    selectedTime: $selectedTime
                                )
                            } else if scheduleViewModel.schedules.isEmpty {
                                CenterInScrollView {
                                    ProjectDatesEmptyState()
                                }
                            } else {
                                FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                                    ForEach(scheduleViewModel.schedules) { schedule in
                                        ProjectDateButton(
                                            schedule: schedule,
                                            selectedSchedule: $selectedSchedule,
                                            selectedTime: $selectedTime
                                        )
                                    }
                                    
                                    customScheduleButton
                                }
                            }
                        }
                        
                        if let selectedSchedule {
                            ScheduleSelectorBody(
                                schedule: selectedSchedule,
                                scheduleTime: $selectedTime,
                                duration: $duration,
                                cost: consultantCost,
                                freeSession: freeSession
                            )
                        }
                    }
                    .padding(.horizontal, 16)
                }
                
                Spacer()
                
                HStack(spacing: 28) {
                    if scheduleViewModel.schedules.isEmpty && !scheduleViewModel.isLoading && !showRequestScheduleContainer {
                        CustomButton(text: "طلب موعد", action: {
                            showRequestScheduleContainer.toggle()
                        })
                    } else {
                        CustomButton(text: "التالي", action: {
                            isDetailsSheetPresented.toggle()
                        }, disabled: selectedTime == "")
                    }
                    
                    Button("إلغاء", action: onClose)
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
                .padding(16)
                .background(Color.whity)
            }
        }
        .sheet(isPresented: $isDetailsSheetPresented) {
            ProjectDetailsBottomSheet(
                isPresented: $isDetailsSheetPresented,
                consultantId: consultantId,
                consultantName: consultantName,
                specialities: specialities,
                hasVideoOption: hasVideoOption,
                date: selectedDate,
                selectedTime: selectedTime,
                duration: $duration,
                cost: consultantCost,
                freeSession: freeSession,
                onFinish: { project, startAt, endAt in
                    onFinish(project, startAt, endAt, showRequestScheduleContainer)
                    onClose()
                }
            )
        }
        .onChange(of: selectedDate) { _ in
            getSchedules()
            selectedSchedule = nil
            showRequestScheduleContainer = false
        }
        .onAppear {
            getSchedules()

            showRequestScheduleContainer = requestSchedule            
        }
    }

    private var customScheduleButton: some View {
        Button(action: {
            showRequestScheduleContainer = true
        }, label: {
            Text("طلب موعد")
                .font(.alexandria12)
                .foregroundColor(.darkGray)
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
                .background(.clear)
                .clipShape(Capsule())
                .overlay(
                    Capsule()
                        .stroke(Color.mainPurple, lineWidth: 1)
                        .opacity(1)
                )
        })
    }

    private func onClose() {
        isPresented = false
    }

    private func getSchedules() -> Void {
        Task {
            await scheduleViewModel.getSchedules(
                consultantId: consultantId,
                date: selectedDate.dateToTimeString("yyyy-MM-dd")
            )
        }
    }
}
