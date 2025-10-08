import Foundation

struct CustomerProjectsStatistics: Codable {
    let completed: Int
}

struct CustomerRating: Codable {
    let avg: Float
    let count: Int
    let professionalism: Int
}

struct Customer: Codable, Identifiable {
    let id: Int
    let name: String
    let type: String
    let gender: String?
    let avatar: String
    let birthdate: String?
    let rating: CustomerRating
    let projects: CustomerProjectsStatistics
    let created_at: String
    let created_at_formatted: String
}
