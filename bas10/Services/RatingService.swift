import Foundation

class RatingService {
    static func create(
        projectId: Int,
        requestId: Int,
        comment: String,
        communication: Int?,
        quality: Int?,
        experience: Int?
    ) async throws -> Void {
        try await NetworkManager.shared.request(
            RatingEndpoints.create(
                projectId: projectId,
                requestId: requestId,
                comment: comment,
                communication: communication,
                quality: quality,
                experience: experience
            )
        )
    }
}
