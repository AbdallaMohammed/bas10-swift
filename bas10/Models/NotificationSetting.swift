import Foundation

struct NotificationSetting: Codable {
    let key: String
    let name: String
    let mail: Bool
    let database: Bool
    let webpush: Bool
    var firebase: Bool
}
