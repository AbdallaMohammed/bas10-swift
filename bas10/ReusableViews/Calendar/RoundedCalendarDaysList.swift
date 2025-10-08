import SwiftUI

struct RoundedCalendarDaysList: View {
    let calendar = Calendar.current
    var today = Date()
    
    var startOfMonth: Date {
        return calendar.date(from: calendar.dateComponents([.year, .month], from: today))!
    }
    
    var endOfMonth: Date {
        return calendar.date(byAdding: .month, value: 1, to: today)!
    }
    
    var daysRange: [Date] {
        var days = [Date]()
        var currentDate = today
        while currentDate <= endOfMonth {
            days.append(currentDate)
            guard let nextDay = calendar.date(byAdding: .day, value: 1, to: currentDate) else {
                break
            }
            currentDate = nextDay
        }
        return days
    }
    
    @Binding var selectedDate: Date
    
    var body: some View {
        HorizontalScrollViewWithReader(items: daysRange, spacing: 16) { date in
            Button(action: {
                selectedDate = date
            }) {
                VStack(spacing: 4) {
                    Text(date.useFormatter(dateFormat: "EEE"))
                        .font(.alexandria12)
                        .foregroundColor(selectedDate.isSameDay(as: date) ? .white : .darkGray)
                    
                    Text(date.useFormatter(dateFormat: "d"))
                        .font(.alexandria10)
                        .foregroundColor(selectedDate.isSameDay(as: date) ? .white : .darkGray)
                }
                .frame(width: 56, height: 56)
                .background(selectedDate.isSameDay(as: date) ? Color.mainPurple : .clear)
                .clipShape(Circle())
                .overlay(
                    Circle()
                        .stroke(Color.mainPurple)
                )
            }
        }
    }
}
