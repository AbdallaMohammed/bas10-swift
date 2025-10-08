import Foundation

class ExtensionRequestService {
    static func send(projectId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            ExtensionRequestEndpoints.send(projectId: projectId)
        )
    }
    
    static func accept(projectId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            ExtensionRequestEndpoints.accept(projectId: projectId)
        )
    }
    
    static func reject(projectId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            ExtensionRequestEndpoints.reject(projectId: projectId)
        )
    }
}
