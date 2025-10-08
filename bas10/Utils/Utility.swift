import Foundation
import SwiftUI

extension String {
    var nilIfEmpty: String? {
        self == "" ? nil : self
    }
    
    func formattedDate(format: String) -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        return formatter.date(from: self)
    }
    
    func timeStringToDate(_ format: String = "h:mm a") -> Date? {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.locale = Locale(identifier: "en")
        return formatter.date(from: self)
    }
}

extension String? {
    func isNotNullOrEmpty() -> Bool{
        return !(self == nil || self!.isEmpty)
    }
}

func getLocalString(_ key: String) -> String {
    return NSLocalizedString(key, comment: "")
}

extension Date: @retroactive Identifiable {
    public var id: TimeInterval {
        return timeIntervalSinceReferenceDate
    }
    
    func isSameDay(as otherDate: Date) -> Bool {
        let calendar = Calendar.current
        return calendar.isDate(self, inSameDayAs: otherDate)
    }
    
    func useFormatter(dateFormat: String, locale: String = "ar") -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = dateFormat
        formatter.locale = Locale(identifier: locale)
        return formatter.string(from: self)
    }
    
    func dateToTimeString(_ format: String = "h:mm a") -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = format
        formatter.locale = Locale(identifier: "en_US_POSIX")
        return formatter.string(from: self)
    }
}

func colorBasedOnType(_ type: String, colors: Array<Color> = [.mainPurple, .mainGreen]) -> Color {
    return type == Constants.CUSTOMER_TYPE ? colors.first! : colors.last!
}

func colorBasedOnTheme(colors: Array<Color> = [.mainPurple, .mainGreen]) -> Color {
    return colorBasedOnType(UserPreferences.shared.getTheme(), colors: colors)
}

struct InnerHeightPreferenceKey: PreferenceKey {
    static let defaultValue: CGFloat = .zero
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

func generateRandomString(length: Int) -> String {
    let characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    return String((0..<length).map { _ in characters.randomElement()! })
}
