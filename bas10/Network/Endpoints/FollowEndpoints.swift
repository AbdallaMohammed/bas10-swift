import Foundation
import Alamofire

enum FollowEndpoints: Endpoint {
    case list(page: Int)
    case toggle(consultantId: Int)
    
    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        case .toggle:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .list:
            return "/profile/followings"
        case .toggle(let consultantId):
            return "/users/\(consultantId)/follow"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let page):
            return ["page": String(page)]
        case .toggle:
            return [:]
        }
    }

    var bodyParameters: Encodable? {
        return nil
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
