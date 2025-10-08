import Foundation
import Alamofire

enum CallEndpoints: Endpoint {
    case token(projectId: Int)
    
    var method: HTTPMethod {
        switch self {
        case .token:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .token(let projectId):
            return "/getstream/\(projectId)/generate-token"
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
