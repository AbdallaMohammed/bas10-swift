import Foundation

class ProjectService {
    static func show(projectId: Int) async throws -> DefaultResponse<Project> {
        try await NetworkManager.shared.request(
            ProjectEndpoints.show(projectId: projectId),
            type: DefaultResponse<Project>.self
        )
    }

    static func create(
        name: String,
        description: String,
        attachments: [String],
        consultants: [Int],
        specialities: [Int],
        categories: [Int],
        startAt: String,
        duration: Double,
        isVideoType: Bool = true,
        freeSession: Bool = false
    ) async throws -> DefaultResponse<Project> {
        try await NetworkManager.shared.request(
            ProjectEndpoints.create(
                name: name,
                description: description,
                attachments: attachments,
                consultants: consultants,
                specialities: specialities,
                categories: categories,
                startAt: startAt,
                duration: duration,
                isVideoType: isVideoType,
                freeSession: freeSession
            ),
            type: DefaultResponse<Project>.self
        )
    }
    
    static func next(userType: String) async throws -> DefaultResponse<Project?> {
        try await NetworkManager.shared.request(
            ProjectEndpoints.next(userType: userType),
            type: DefaultResponse<Project?>.self
        )
    }
}
