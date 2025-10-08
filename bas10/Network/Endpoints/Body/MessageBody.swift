import Foundation

struct MessageBody: Encodable {
    let body: String
    let attachments: [String]
}
