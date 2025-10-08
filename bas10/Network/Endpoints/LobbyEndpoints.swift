import Foundation
import Alamofire

enum LobbyEndpoints: Endpoint {
    case joined(projectId: Int)

    var method: HTTPMethod {
        switch self {
        case .joined:
            return .post
        }
    }

    var path: String {
        switch self {
        case .joined(let projectId):
            return "/projects/\(projectId)/joined-lobby"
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
