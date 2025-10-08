import Foundation
import Alamofire

enum MessageEndpoints: Endpoint {
    case listRooms
    case list(userId: Int, page: Int)
    case send(userId: Int, roomId: Int, body: String, attachments: [String])
    case delete(roomId: String)
    
    var method: HTTPMethod {
        switch self {
        case .listRooms, .list:
            return .get
        case .send:
            return .post
        case .delete:
            return .delete
        }
    }
    
    var path: String {
        switch self {
        case .listRooms:
            return "/profile/rooms"
        case .list(let userId, _):
            return "/users/\(userId)/chat/room"
        case .send(let userId, let roomId, _, _):
            return "/users/\(userId)/chat/rooms/\(roomId)/send-message"
        case .delete(let roomId):
            return "/rooms/\(roomId)"
        }
    }
    
    var urlParameters: [String : String?] {
        switch self {
        case .list(_, let page):
            return ["page": String(page)]
        default:
            return [:]
        }
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .send(_, _, let body, let attachments):
            return MessageBody(body: body, attachments: attachments)
        default:
            return nil
        }
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}


