import Foundation

struct Link: Codable {
    let href: String
    let method: String
}

struct MediaLinks: Codable {
    let delete: Link
}

struct Media: Codable, Identifiable {
    let id: Int
    let name: String
    let url: String
    let type: String
    let mime_type: String
    let human_readable_size: String
    let links: MediaLinks
}
