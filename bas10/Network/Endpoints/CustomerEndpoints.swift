import Foundation
import Alamofire

enum CustomerEndpoints: Endpoint {
    case show(id: Int)

    var method: HTTPMethod {
        switch self {
        case .show:
            return .get
        }
    }

    var path: String {
        switch self {
        case .show(let id):
            return "/users/\(id)"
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
