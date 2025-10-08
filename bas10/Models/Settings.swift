import Foundation

struct AppSettings: Codable {
    let name: String
    let logo: String
    let beta_badge: Bool
    let latest_version: String
    let whatsapp: String
}

struct PusherOptions: Codable {
    let cluster: String
    let encrypted: Bool
    let host: String?
    let ws_port: Int?
    let wss_port: Int?
    let scheme: String?
}

struct PusherSettings: Codable {
    let app_id: String
    let app_key: String
    let options: PusherOptions
}

struct AuthSettings: Codable {
    let sms: Bool
}

struct Settings: Codable {
    let app: AppSettings
    let pusher: PusherSettings
    let auth: AuthSettings
}
