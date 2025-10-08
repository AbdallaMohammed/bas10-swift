import Foundation
import Alamofire

enum OnlineEndpoints: Endpoint {
    case markAsOnline(onlineMinutes: Int)
    case markAsOffline
    
    var method: HTTPMethod {
        switch self {
        case .markAsOnline, .markAsOffline:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .markAsOnline:
            return "/profile/online"
        case .markAsOffline:
            return "/profile/offline"
        }
    }
    
    var urlParameters: [String : String?] {
        return [:]
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .markAsOnline(let onlineMinutes):
            return ["online_until": onlineMinutes]
        default:
            return nil
        }
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}
