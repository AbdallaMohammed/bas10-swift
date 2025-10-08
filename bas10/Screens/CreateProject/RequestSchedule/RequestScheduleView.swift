import SwiftUI

struct RequestScheduleView: View {
    @Binding var duration: Double
    @Binding var selectedTime: String
    
    @State private var selectedHours: Int = 0
    @State private var selectedMinutes: Int = 0
    @State private var isAM: Bool = true
    
    var body: some View {
        VStack(spacing: 16) {
            HStack {
                Picker("Hours", selection: $selectedHours) {
                    ForEach(0...12, id: \.self) { hour in
                        Text("\(hour) ساعة")
                            .font(.alexandria14)
                            .foregroundColorBasedOnTheme()
                            .tag(hour)
                    }
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: 80)
                .onChange(of: selectedHours) { _ in updateSelectedTime() }

                Text(":")
                    .font(.largeTitle)
                    .padding(.horizontal)
                    .foregroundColorBasedOnTheme()

                Picker("Minutes", selection: $selectedMinutes) {
                    ForEach(0..<60, id: \.self) { minute in
                        Text(String(format: "%02d دقيقة", minute))
                            .font(.alexandria14)
                            .foregroundColorBasedOnTheme()
                            .tag(minute)
                    }
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: 100)
                .onChange(of: selectedMinutes) { _ in updateSelectedTime() }
                
                Picker("AM/PM", selection: $isAM) {
                    Text("ص")
                        .font(.alexandria14)
                        .foregroundColorBasedOnTheme()
                        .tag(true)
                    Text("م")
                        .font(.alexandria14)
                        .foregroundColorBasedOnTheme()
                        .tag(false)
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: 70)
                .onChange(of: isAM) { _ in updateSelectedTime() }
            }
            
            ScheduleDurationStepper(
                scheduleTime: .constant(""),
                duration: $duration,
                canRequest: true
            )
        }
    }
    
    private func updateSelectedTime() {
        let calendar = Calendar.current
        var components = DateComponents()
        components.hour = selectedHours % 12 + (isAM ? 0 : 12)
        components.minute = selectedMinutes
        
        if let date = calendar.date(from: components) {
            let formatter = DateFormatter()
            formatter.dateFormat = "h:mm a"
            formatter.locale = Locale(identifier: "en")
            selectedTime = formatter.string(from: date)
        }
    }
}
