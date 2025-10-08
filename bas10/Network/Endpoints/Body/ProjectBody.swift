import Foundation

struct ProjectBody: Encodable {
    let name: String
    let description: String
    let attachments: [String]
    let consultants: [Int]
    let specialities: [Int]
    let categories: [Int]
    let start_at: String
    let duration: Double
    let is_video_type: Bool
    let free_session: Bool
}
