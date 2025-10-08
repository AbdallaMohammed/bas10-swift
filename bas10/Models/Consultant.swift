import Foundation

struct ConsultantRating: Codable {
    let avg: Float
    let count: Int
    let professionalism: Int?
    let communication: Int?
    let quality: Int?
    let experience: Int?
}

struct ConsultantProjectsStatistics: Codable {
    let completed: Int
    let waiting: Int
    let extension_percentage: Int
}

struct ConsultantStatistics: Codable {
    let waitings_count: Int?
    let projects_count: Int?
    let invitations_count: Int?
    let completed_projects_count: Int?
    let completed_requests_count: Int?
    let cancelled_projects_count: Int?
}

struct ConsultantSettings: Codable {
    let schedules: [Schedule]
}

struct ConsultantMedals: Codable {
    let vanguard: Bool
}

struct ConsultantMeetingPreferences: Codable {
    let video: Bool
    let audio: Bool
    let meeting_gender: Bool
    let free_session_available: Bool
}

struct ConsultantAuthorize: Codable {
    let free_session: Bool
}

struct Consultant: Codable, Identifiable {
    let id: Int
    let name: String
    let type: String
    let gender: String?
    let avatar: String
    let birthdate: String?
    let bio: String?
    let certificates: [Certificate]
    let experiences: [Experience]
    let categories: [Category]
    let specialities: [Speciality]
    let rating: ConsultantRating
    let projects: ConsultantProjectsStatistics
    let schedules: [Schedule]
    let medals: ConsultantMedals?
    let meeting_preferences: ConsultantMeetingPreferences
    let session_cost: Double
    let followers_count: Int
    let is_followed: Bool
    let favoriters_count: Int
    let is_favorited: Bool
    let is_online: Bool
    let was_online: Bool
    let created_at: String
    let created_at_formatted: String
    let slug: String
    let accounts: UserSocialAccounts?
    let authorize: ConsultantAuthorize
    
    func firstNSpecialities(_ n: Int) -> [Speciality] {
        return Array(self.specialities.prefix(n))
    }
    
    func hasVanguardMedal() -> Bool {
        return self.medals?.vanguard ?? false
    }
}
