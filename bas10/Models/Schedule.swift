import Foundation
import SwiftUI

enum ScheduleColor: Int, Codable {
    case GREEN = 0
    case YELLOW = 1
    case GRAY = 2
}

struct ScheduleForm: Codable {
    let day_name: String
    let from_time: String
    let to_time: String
    let is_repeat: Bool
}

struct Schedule: Codable, Identifiable {
    let id: Int
    let day_name: String
    let from_time: String
    let to_time: String
    let is_repeat: Bool
    
    var color: ScheduleColor = .GRAY
    var cost: Int = 10
    
    public func getSelectedScheduleColor() -> Color {
        if self.color == .GREEN {
            return .mainGreen
        } else if self.color == .YELLOW {
            return .yellow
        }
        return .fromHexString("#808080")
    }
}

struct ScheduleInput: Encodable, Identifiable, Equatable {
    var id = UUID()
    var day_name: String
    var from_time: Date
    var to_time: Date
    var is_repeat: Bool
}
