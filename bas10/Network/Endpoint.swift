import Foundation
import Alamofire

protocol Endpoint {
    var method: HTTPMethod { get }
    var path: String { get }
    var urlParameters: [String: String?] { get }
    var bodyParameters: Encodable? { get }
    var headers: HTTPHeaders { get }
}
