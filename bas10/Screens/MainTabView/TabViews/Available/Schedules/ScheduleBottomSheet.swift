import SwiftUI

struct ScheduleBottomSheet: View {
    @Binding var isPresented: Bool
    
    @StateObject private var authenticationManager = AuthenticationManager.shared
    @StateObject private var scheduleViewModel = ScheduleViewModel()
    
    let calendar = Calendar.current
    
    @State private var selectedDays: [String] = []
    @State private var fromTime: Date = Date()
    @State private var toTime: Date = Date()
    
    @State private var isSelectingFromTime: Bool = false
    @State private var isSelectingToTime: Bool = false
    
    @State private var scheduleInputs: [String:[ScheduleInput]] = [
        "saturday": [],
        "sunday": [],
        "monday": [],
        "tuesday": [],
        "wednesday": [],
        "thursday": [],
        "friday": []
    ]
    
    @State private var scheduleRepeat: [String:Bool] = [
        "saturday": false,
        "sunday": false,
        "monday": false,
        "tuesday": false,
        "wednesday": false,
        "thursday": false,
        "friday": false
    ]
    
    var body: some View {
        BaseSheetView(title: "الجدولة") {
            VStack {
                ScrollView(showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("أيام الاسبوع")
                            .font(.alexandria16)
                            .foregroundColor(.darkGray)
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 8) {
                                ForEach(Constants.weekDaysKeys, id: \.self) { dayIndex in
                                    if let day = Constants.weekdays[dayIndex] {
                                        Button(action: {
                                            toggleDateSelection(dayIndex)
                                        }, label: {
                                            VStack(spacing: 8) {
                                                Text(day)
                                                    .font(.alexandria12)
                                                    .foregroundColor(selectedDays.contains(dayIndex) ? .white : .darkGray)
                                            }
                                            .frame(width: 52, height: 52)
                                            .background(selectedDays.contains(dayIndex) ? Color.mainGreen : .clear)
                                            .clipShape(Circle())
                                            .overlay(
                                                Circle()
                                                    .stroke(Color.mainGreen)
                                            )
                                        })
                                    }
                                }
                            }
                            .padding(.vertical, 4)
                        }
                    }
                    
                    if scheduleViewModel.isLoading {
                        ProgressView()
                    } else {
                        if !selectedDays.isEmpty {
                            VStack(spacing: 32) {
                                ForEach(selectedDays, id: \.self) { day in
                                    ScheduleDay(
                                        dayKey: day,
                                        schedules: Binding(
                                            get: { return scheduleInputs[day] ?? [] },
                                            set: { newSchedules in
                                                scheduleInputs[day] = newSchedules
                                            }
                                        ),
                                        isRepeatingOn: Binding(
                                            get: { return scheduleRepeat[day] ?? false },
                                            set: { scheduleRepeat[day] = $0 }
                                        )
                                    )
                                }
                            }
                        } else {
                            CenterInScrollView {
                                ScheduleEmptyState()
                            }
                        }
                    }
                }
                .padding(.horizontal, 16)
                
                Spacer()
                
                HStack(spacing: 8) {
                    CustomButton(
                        text: "تأكيد",
                        action: onSubmitForm,
                        disabled: scheduleInputs.isEmpty,
                        isLoading: scheduleViewModel.isLoading
                    )
                }
                .padding(16)
                .background(Color.greenWhity)
            }
        }
        .onAppear {
            Task {
                await scheduleViewModel.getSchedules(consultantId: authenticationManager.user?.id ?? 0)
                
                for schedule in scheduleViewModel.schedules {
                    parseAndPushSchedule(schedule)
                }
            }
        }
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func toggleDateSelection(_ day: String) {
        if let index = selectedDays.firstIndex(of: day) {
            selectedDays.remove(at: index)
            scheduleInputs.removeValue(forKey: day)
        } else {
            selectedDays.append(day)
        }
    }
    
    private func getSchedules() {
        Task {
            await scheduleViewModel.getSchedules(consultantId: authenticationManager.user?.id ?? 0)
            
            for schedule in scheduleViewModel.schedules {
                parseAndPushSchedule(schedule)
            }
        }
    }
    
    private func onSubmitForm() {
        var schedules: [ScheduleForm] = []
        
        for daySchedules in scheduleInputs.values {
            for scheduleInput in daySchedules {
                let from = scheduleInput.from_time.useFormatter(dateFormat: "hh:mm a", locale: "en")
                let to = scheduleInput.to_time.useFormatter(dateFormat: "hh:mm a", locale: "en")
                
                schedules.append(
                    ScheduleForm(
                        day_name: scheduleInput.day_name,
                        from_time: from,
                        to_time: to,
                        is_repeat: scheduleRepeat[scheduleInput.day_name] ?? false
                    )
                )
            }
        }
        
        Task {
            await scheduleViewModel.update(schedules: schedules)
            onClose()
        }
    }
    
    private func parseAndPushSchedule(_ schedule: Schedule) {
        if !selectedDays.contains(where: { day in schedule.day_name == day }) {
            selectedDays.append(schedule.day_name)
        }

        scheduleInputs[schedule.day_name]?.append(
            ScheduleInput(
                day_name: schedule.day_name,
                from_time: schedule.from_time.timeStringToDate() ?? Date(),
                to_time: schedule.to_time.timeStringToDate() ?? Date(),
                is_repeat: schedule.is_repeat
            )
        )
        
        scheduleRepeat[schedule.day_name] = schedule.is_repeat
    }
}
