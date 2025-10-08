import Foundation

struct Experience: Codable, Identifiable {
    let id: Int
    let job_title: String?
    let issuer: String?
    let year: String?
}

struct ExperienceInput: Identifiable, Encodable {
    var id = UUID()
    var job_title: String
    var issuer: String
    var year: String
}
