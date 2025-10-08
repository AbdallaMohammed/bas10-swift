import Foundation

struct NotificationUser: Codable {
    let id: Int
    let name: String
    let avatar: String
}

struct Notification: Identifiable, Codable {
    let id: String
    let title: String
    let body: String
    let user: NotificationUser
    let is_read: Bool
    let created_at: String
    let created_at_formated: String
    let link: String?
    
    func getSimpleLink() -> String? {
        guard let link = link else { return nil }
        return link.replacingOccurrences(of: "bas10://", with: "")
    }
}
