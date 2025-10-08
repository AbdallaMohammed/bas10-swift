import Foundation
import Alamofire

enum CountryEndpoints: Endpoint {
    case list(name: String)

    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        }
    }

    var path: String {
        switch self {
        case .list:
            return "/countries"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let name):
            return ["name": String(name)]
        }
    }

    var bodyParameters: Encodable? {
        return nil
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
