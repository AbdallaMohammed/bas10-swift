import Foundation

class InvitationService {
    static func accept(projectId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            InvitationEndpoints.accept(projectId: projectId)
        )
    }
    
    static func reject(projectId: Int, reasonTitle: String, reason: String) async throws -> Void {
        try await NetworkManager.shared.request(
            InvitationEndpoints.reject(projectId: projectId, reasonTitle: reasonTitle, reason: reason)
        )
    }
}
