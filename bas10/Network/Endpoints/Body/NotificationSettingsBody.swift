import Foundation

struct NotificationSettingBody: Encodable {
    let database: Bool
    let mail: Bool
    let webpush: Bool
    let firebase: Bool
}

struct NotificationSettingsBody: Encodable {
    let notify: [String: NotificationSettingBody]
}
