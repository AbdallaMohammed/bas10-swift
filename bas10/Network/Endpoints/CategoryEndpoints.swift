import Foundation
import Alamofire

enum CategoryEndpoints: Endpoint {
    case list(specialities: [Int], consultantId: Int)
    case create(name: String, specialityId: Int)
    
    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        case .create:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .list:
            return "/select/categories"
        case .create:
            return "/categories"
        }
    }
    
    var urlParameters: [String : String?] {
        switch self {
        case .list(let specialities, let consultantId):
            return [
                "specialities": specialities.map(String.init).joined(separator: ","),
                "consultant_id": String(consultantId)
            ]
        default:
            return [:]
        }
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .create(let name, let specialityId):
            return ["name": name, "speciality_id": String(specialityId)]
        default:
            return nil
        }
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}
