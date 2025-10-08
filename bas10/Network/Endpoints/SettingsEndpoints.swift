import Foundation
import Alamofire

enum SettingsEndpoints: Endpoint {
    case list
    
    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        }
    }
    
    var path: String {
        switch self {
        case .list:
            return "/settings"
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


