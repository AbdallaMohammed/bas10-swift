import Foundation

@MainActor
class FollowViewModel: ObservableObject {
    func toggleFollow(consultantId: Int) async throws -> Void {
        try await FollowService.toggle(consultantId: consultantId)
    }
}
