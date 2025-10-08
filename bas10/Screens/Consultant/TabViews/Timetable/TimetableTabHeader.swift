import SwiftUI

struct TimetableTabHeader: View {
    @Binding var date: Date
    
    var body: some View {
        HStack(spacing: 0) {
            Button(
                action: decrementMonth,
                label: {
                    Image("icon_caret_right")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .foregroundColor(.darkGray)
                }
            )
            Spacer()
            Text(date.useFormatter(dateFormat: "MMMM yyyy"))
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            Spacer()
            Button(
                action: incrementMonth,
                label: {
                    Image("icon_caret_left")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .foregroundColor(.darkGray)
                }
            )
        }
    }
    
    private func incrementMonth() {
        let calendar = Calendar.current
        if let newDate = calendar.date(byAdding: .month, value: 1, to: date) {
            let startOfNewMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: newDate))!
            date = startOfNewMonth
        }
    }
    
    private func decrementMonth() {
        let calendar = Calendar.current
        let today = Date()
        
        let selectedComponents = calendar.dateComponents([.year, .month], from: date)
        let todayComponents = calendar.dateComponents([.year, .month], from: today)
        
        if selectedComponents.year! > todayComponents.year! ||
           (selectedComponents.year! == todayComponents.year! && selectedComponents.month! > todayComponents.month!) {
            if let newDate = calendar.date(byAdding: .month, value: -1, to: date) {
                let startOfNewMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: newDate))!
                date = startOfNewMonth
            }
        }
    }
}

#Preview {
    TimetableTabHeader(date: .constant(Date()))
}
