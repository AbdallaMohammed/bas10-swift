import SwiftUI

struct ScheduleSelectorBody: View {
    let schedule: Schedule

    @Binding var scheduleTime: String
    @Binding var duration: Double

    let cost: Double
    let freeSession: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            TimeStepper(
                selectedTime: $scheduleTime,
                startTime: schedule.from_time,
                endTime: schedule.to_time,
                step: 10,
                title: "البداية"
            )

            ScheduleDurationStepper(
                schedule: schedule,
                scheduleTime: $scheduleTime,
                duration: $duration,
                disabled: freeSession
            )
            
            if !freeSession {
                HStack(spacing: 8) {
                    Text("التكلفة")
                        .font(.alexandria10)
                        .foregroundColor(.mainGray)

                    styledPrice("\(String(duration * (cost / 10)))", numberFont: .alexandria14, color: .darkGray)
                }
            }
        }
    }
}
