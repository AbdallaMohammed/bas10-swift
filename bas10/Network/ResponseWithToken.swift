import Foundation

struct ResponseWithToken<T: Codable>: DefaultResponseProtocol, Codable {
    let data: T
    let token: String
}
