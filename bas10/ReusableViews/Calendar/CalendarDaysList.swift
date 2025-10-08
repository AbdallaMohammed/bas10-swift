import SwiftUI

enum DateOrSeparator: Identifiable {
    case date(Date)
    case separator

    var id: UUID {
        switch self {
        case .date(let date):
            return UUID(uuidString: "\(date.timeIntervalSince1970)") ?? UUID()
        case .separator:
            return UUID()
        }
    }
}

struct CalendarDaysList: View {
    let calendar = Calendar.current
    @Binding var selectedDate: Date
    
    var startOfMonth: Date {
        return calendar.date(from: calendar.dateComponents([.year, .month], from: selectedDate))!
    }
    
    var endOfMonth: Date {
        guard let lastDayOfMonth = calendar.date(byAdding: .month, value: 1, to: startOfMonth) else {
            return selectedDate
        }
        return calendar.date(byAdding: .day, value: -1, to: lastDayOfMonth)!
    }
    
    var daysRange: [Date] {
        var days = [Date]()
        var currentDate = startOfMonth
        let today = Calendar.current.startOfDay(for: Date())

        while calendar.compare(currentDate, to: endOfMonth, toGranularity: .day) != .orderedDescending {
            if calendar.isDate(startOfMonth, equalTo: today, toGranularity: .month) {
                if currentDate >= today {
                    days.append(currentDate)
                }
            } else {
                days.append(currentDate)
            }

            guard let nextDay = calendar.date(byAdding: .day, value: 1, to: currentDate) else { break }
            currentDate = nextDay
        }
        
        return days
    }
    
    var nextMonthStartDays: [Date] {
        guard let startOfNextMonth = calendar.date(byAdding: .month, value: 1, to: startOfMonth) else {
            return []
        }
        
        return (0..<7).compactMap { offset in
            calendar.date(byAdding: .day, value: offset, to: startOfNextMonth)
        }
    }
    
    var isInLastDaysOfMonth: Bool {
        let today = calendar.startOfDay(for: Date())
        guard calendar.isDate(today, equalTo: selectedDate, toGranularity: .month) else { return false }
        
        guard let thresholdDate = calendar.date(byAdding: .day, value: -6, to: endOfMonth) else { return false }
        
        return today >= thresholdDate
    }
    
    var fullDaysRange: [DateOrSeparator] {
        let currentMonthDays = daysRange.map { DateOrSeparator.date($0) }
        
        guard isInLastDaysOfMonth else {
            return currentMonthDays
        }
        
        let separator = [DateOrSeparator.separator]
        let nextMonthDays = nextMonthStartDays.map { DateOrSeparator.date($0) }

        return currentMonthDays + separator + nextMonthDays
    }

    var body: some View {
        HorizontalScrollViewWithReader(items: fullDaysRange, spacing: 16) { item in
            switch item {
            case .date(let date):
                Button(action: {
                    selectedDate = date
                }, label: {
                    VStack(spacing: 6) {
                        Text(date.useFormatter(dateFormat: "d"))
                            .font(.alexandria14)
                            .foregroundColor(selectedDate.isSameDay(as: date) ? Color.white : Color.darkGray)
                            .frame(width: 24, height: 24)
                            .background(
                                Circle()
                                    .fill(selectedDate.isSameDay(as: date) ? Color.mainPurple : Color.clear)
                            )
                        
                        Text(date.useFormatter(dateFormat: "EEE"))
                            .font(.alexandria14)
                            .foregroundColor(selectedDate.isSameDay(as: date) ? Color.mainPurple : Color.darkGray)
                    }
                })
            case .separator:
                Rectangle()
                    .fill(Color.gray.opacity(0.5))
                    .frame(width: 2, height: 48)
                    .padding(.horizontal, 8)
            }
        }
    }
}
