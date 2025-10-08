import Foundation

struct Room: Identifiable, Codable {
    let id: Int
    let name: String
    let avatar: String
    let lastMessage: Message?
    let user_id: Int
    let created_at: String
    let created_at_formatted: String
}
