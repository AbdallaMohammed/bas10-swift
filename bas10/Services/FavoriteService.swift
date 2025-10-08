import Foundation

class FavoriteService {
    static func list(page: Int) async throws -> DefaultResponse<[Consultant]> {
        try await NetworkManager.shared.request(
            FavoriteEndpoints.list(page: page),
            type: DefaultResponse<[Consultant]>.self
        )
    }
    
    static func toggle(consultantId: Int) async throws -> Void {
        try await NetworkManager.shared.request(
            FavoriteEndpoints.toggle(consultantId: consultantId)
        )
    }
}
