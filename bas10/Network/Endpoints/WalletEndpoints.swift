import Foundation
import Alamofire

enum WalletEndpoints: Endpoint {
    case wallet
    case charge(amount: Double, projectId: Int?)
    case transactions
    
    var method: HTTPMethod {
        switch self {
        case .wallet, .transactions:
            return .get
        case .charge:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .wallet:
            return "/profile/wallet"
        case .charge:
            return "/profile/wallet/deposit"
        case .transactions:
            return "/profile/wallet/transactions"
        }
    }
    
    var urlParameters: [String : String?] {
        switch self {
        case .charge(_, let projectId):
            if let projectId {
                return ["project_id": String(projectId)]
            }
            return [:]
        default:
            return [:]
        }
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .charge(let amount, _):
            return ["amount": amount]
        default:
            return nil
        }
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
