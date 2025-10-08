import Foundation
import Alamofire

enum InvitationEndpoints: Endpoint {
    case accept(projectId: Int)
    case reject(projectId: Int, reasonTitle: String, reason: String)
    
    var method: HTTPMethod {
        switch self {
        case .accept, .reject:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .accept(let projectId):
            return "/projects/\(projectId)/invitation/accept"
        case .reject(let projectId, _, _):
            return "/projects/\(projectId)/invitation/reject"
        }
    }
    
    var urlParameters: [String : String?] {
        return [:]
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .reject(_, let reasonTitle, let reason):
            return ["title": reasonTitle, "reason": reason]
        default:
            return nil
        }
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}



