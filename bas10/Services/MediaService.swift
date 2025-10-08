import Foundation

class MediaService {
    static func upload(fileURL: URL, collection: String) async throws -> DefaultResponseWithToken<[Media]> {
        try await NetworkManager.shared.uploadFile(
            MediaEndpoints.upload,
            fileURL: fileURL,
            collection: collection,
            type: DefaultResponseWithToken<[Media]>.self
        )
    }
    
    static func listMedia(projectId: Int) async throws -> DefaultResponse<[Media]> {
        try await NetworkManager.shared.request(
            MediaEndpoints.listMedia(projectId: projectId),
            type: DefaultResponse<[Media]>.self
        )
    }
}
