import Foundation

import Foundation

class SettingsService {
    static func get() async throws -> Settings {
        try await NetworkManager.shared.request(
            SettingsEndpoints.list,
            type: Settings.self
        )
    }
}
