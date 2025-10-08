import SwiftUI

struct TimeStepper: View {
    @Binding var selectedTime: String
    
    var startTime: String
    var endTime: String
    var step: Int = 10
    
    var title: String
    var spacing: CGFloat = 8
    
    var body: some View {
        HStack(spacing: spacing) {
            Text(title)
                .font(.alexandria10)
                .foregroundColor(.mainGray)
            
            Stepper(selectedTime, onIncrement: {
                incrementTime()
            }, onDecrement: {
                decrementTime()
            })
            .font(.alexandria14)
        }
    }
    
    private func dateToTimeString(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm"
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: date)
    }
    
    private func incrementTime() {
        if let date = selectedTime.timeStringToDate(),
           let endDate = endTime.timeStringToDate() {
            let nextTime = Calendar.current.date(byAdding: .minute, value: step, to: date)!
            if nextTime <= endDate {
                selectedTime = nextTime.dateToTimeString()
            } else {
                selectedTime = endTime
            }
        }
    }
    
    private func decrementTime() {
        if let date = selectedTime.timeStringToDate(),
           let startDate = startTime.timeStringToDate() {
            let previousTime = Calendar.current.date(byAdding: .minute, value: -step, to: date)!
            if previousTime >= startDate {
                selectedTime = previousTime.dateToTimeString()
            } else {
                selectedTime = startTime
            }
        }
    }
}

#Preview {
    TimeStepper(selectedTime: .constant("09:00"), startTime: "09:00", endTime: "12:00", title: "البداية")
}
