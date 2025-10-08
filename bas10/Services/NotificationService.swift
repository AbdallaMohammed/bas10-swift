import Foundation

class NotificationService {
    static func list(page: Int) async throws -> DefaultResponse<[Notification]> {
        try await NetworkManager.shared.request(
            NotificationEndpoints.list(page: page),
            type: DefaultResponse<[Notification]>.self
        )
    }

    static func settings() async throws -> DefaultResponse<[NotificationSetting]> {
        try await NetworkManager.shared.request(
            NotificationEndpoints.settings,
            type: DefaultResponse<[NotificationSetting]>.self
        )
    }

    static func updateSettings(settings: [NotificationSetting]) async throws -> Void {
        try await NetworkManager.shared.request(
            NotificationEndpoints.updateSettings(settings: settings)
        )
    }
}
