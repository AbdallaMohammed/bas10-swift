import Foundation

class OnlineService {
    static func markAsOnline(onlineMinutes: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            OnlineEndpoints.markAsOnline(onlineMinutes: onlineMinutes)
        )
    }

    static func markAsOffline() async throws -> Void {
        try await NetworkManager.shared.request(
            OnlineEndpoints.markAsOffline
        )
    }
}
