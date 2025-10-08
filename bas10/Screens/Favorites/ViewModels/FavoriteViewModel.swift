import Foundation

@MainActor
class FavoriteViewModel: ObservableObject {
    func toggleFavorite(consultantId: Int) async throws -> Void {
        try await FavoriteService.toggle(consultantId: consultantId)
    }
}
