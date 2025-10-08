import Foundation

struct RatingUser: Codable, Identifiable {
    let id: Int
    let name: String
    let type: String
}

struct Rating: Codable, Identifiable {
    let id: Int
    let comment: String
    let professionalism: Int
    let communication: Int?
    let quality: Int?
    let experience: Int?
    let user: RatingUser
    let created_at: String
    let created_at_formatted: String
}
