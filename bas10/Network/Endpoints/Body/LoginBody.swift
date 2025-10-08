import Foundation

struct LoginBody: Encodable {
    let type: String
    let username: String
    let phone_code: String
    let message_type: String
}
