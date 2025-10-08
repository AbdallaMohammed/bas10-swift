import Foundation
import Alamofire

enum SpecialityEndpoints: Endpoint {
    case list(page: Int)

    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        }
    }

    var path: String {
        switch self {
        case .list:
            return "/select/specialities"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let page):
            return ["page": String(page)]
        }
    }

    var bodyParameters: Encodable? {
        return nil
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
