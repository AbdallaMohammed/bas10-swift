import SwiftUI

struct HomeCalendar: View {
    @Binding var date: Date
    
    private var isFutureMonth: Bool {
        let calendar = Calendar.current
        let now = Date()
        let startOfThisMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: now))!
        let startOfSelectedMonth = calendar.date(from: calendar.dateComponents([.year, .month], from: date))!
        return startOfSelectedMonth > startOfThisMonth
    }
    
    var body: some View {
        VStack(spacing: 6) {
            HStack {
                if isFutureMonth {
                    Button(action: decrementMonth, label: {
                        Image("icon_caret_right")
                            .resizable()
                            .frame(width: 16, height: 16)
                            .foregroundColor(.darkGray)
                    })
                    Spacer()
                }
                
                Text(date.useFormatter(dateFormat: "MMMM yyyy"))
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
                Spacer()
                Button(action: incrementMonth, label: {
                    Image("icon_caret_left")
                        .resizable()
                        .frame(width: 16, height: 16)
                        .foregroundColor(.darkGray)
                })
            }
            .padding(.trailing, 16)
            
            CalendarDaysList(selectedDate: $date)
        }
        .padding(.leading, 16)
        .padding(.bottom, 16)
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
