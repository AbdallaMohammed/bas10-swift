import Foundation

struct StreamCall: Codable, Identifiable {
    let id: String
}

struct StreamCallResponse: Codable {
    let call: StreamCall
}
