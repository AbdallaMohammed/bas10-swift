import Foundation

class MessageService {    
    static func list(userId: Int, page: Int = 1) async throws -> RoomConversationsResponse {
        try await NetworkManager.shared.request(
            MessageEndpoints.list(userId: userId, page: page),
            type: RoomConversationsResponse.self
        )
    }
    
    static func send(userId: Int, roomId: Int, body: String, attachments: [String]) async throws -> Void {
        try await NetworkManager.shared.request(
            MessageEndpoints.send(userId: userId, roomId: roomId, body: body, attachments: attachments)
        )
    }
}
