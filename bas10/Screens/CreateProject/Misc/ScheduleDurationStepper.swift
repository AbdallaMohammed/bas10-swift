import SwiftUI

struct ScheduleDurationStepper: View {
    var schedule: Schedule?
    
    @Binding var scheduleTime: String
    @Binding var duration: Double
    
    var disabled: Bool = false
    var canRequest: Bool = false
    
    var body: some View {
        HStack(spacing: 8) {
            Text("المدة")
                .font(.alexandria10)
                .foregroundColor(.mainGray)
            
            Stepper(
                "\(String(duration))",
                onIncrement: incrementDuration,
                onDecrement: decrementDuration
            )
            .font(.alexandria14)
            .disabled(disabled)
            .opacity(disabled ? 0.7 : 1)
        }
    }
    
    private func incrementDuration() {
        guard let schedule,
              let fromTime = scheduleTime.timeStringToDate(),
              let toTime = schedule.to_time.timeStringToDate()
        else {
            if canRequest {
                duration += 10
            }
            return
        }
        
        let newDuration = duration + 10
        let newEndTime = fromTime.addingTimeInterval(TimeInterval(newDuration * 60))
        
        if newEndTime <= toTime {
            duration = newDuration
        }
    }
    
    private func decrementDuration() {
        if duration - 10 >= 10 {
            duration -= 10
        }
    }
}
