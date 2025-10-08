import Foundation

class CallService {
    static func token(projectId: Int) async throws -> StreamTokenResponse {
        try await NetworkManager.shared.request(
            CallEndpoints.token(projectId: projectId),
            type: StreamTokenResponse.self
        )
    }
}
