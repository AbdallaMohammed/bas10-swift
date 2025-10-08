import Foundation

class FollowService {
    static func list(page: Int) async throws -> DefaultResponse<[Consultant]> {
        try await NetworkManager.shared.request(
            FollowEndpoints.list(page: page),
            type: DefaultResponse<[Consultant]>.self
        )
    }
    
    static func toggle(consultantId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            FollowEndpoints.toggle(consultantId: consultantId)
        )
    }
}
