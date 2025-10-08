import SwiftUI

struct ProjectDateButton: View {
    var schedule: Schedule
    
    @Binding var selectedSchedule: Schedule?
    @Binding var selectedTime: String
    
    var body: some View {
        Button(action: {
            selectedSchedule = schedule
            selectedTime = schedule.from_time
        }, label: {
            Text("\(schedule.to_time) - \(schedule.from_time)")
                .font(.alexandria12)
                .foregroundColor(isScheduleSelected(schedule) ? .white : .darkGray)
                .padding(.vertical, 12)
                .padding(.horizontal, 16)
                .background(isScheduleSelected(schedule) ? .green : .clear)
                .clipShape(Capsule())
                .overlay(
                    Capsule().stroke(Color.mainPurple, lineWidth: 1)
                        .opacity(isScheduleSelected(schedule) ? 0 : 1)
                )
        })
    }
    
    private func isScheduleSelected(_ schedule: Schedule) -> Bool {
        return selectedSchedule?.id == schedule.id
    }
}
