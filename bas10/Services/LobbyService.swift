import Foundation

class LobbyService {
    static func joined(projectId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            LobbyEndpoints.joined(projectId: projectId)
        )
    }
}
