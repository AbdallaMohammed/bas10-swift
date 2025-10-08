import Foundation

struct RoomConversationsResponse: Codable {
    let data: [Message]
    let room: Room
}
