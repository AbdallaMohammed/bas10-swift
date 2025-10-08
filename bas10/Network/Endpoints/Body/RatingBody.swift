import Foundation

struct RatingContentBody: Encodable {
    let comment: String
    let communication: Int?
    let quality: Int?
    let experience: Int?
}

struct RatingBody: Encodable {
    let ratings: [Int: RatingContentBody]
}
