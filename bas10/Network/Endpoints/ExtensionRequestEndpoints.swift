import Foundation
import Alamofire

enum ExtensionRequestEndpoints: Endpoint {
    case send(projectId: Int)
    case accept(projectId: Int)
    case reject(projectId: Int)
    
    var method: HTTPMethod {
        return .post
    }
    
    var path: String {
        switch self {
        case .send(let projectId):
            return "/projects/\(projectId)/extension_requests/send"
        case .accept(let projectId):
            return "/projects/\(projectId)/extension_requests/accept"
        case .reject(let projectId):
            return "/projects/\(projectId)/extension_requests/reject"
        }
    }

    var urlParameters: [String : String?] {
        return [:]
    }

    var bodyParameters: Encodable? {
        return nil
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
