import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let email: String
    let phone: String?
    let phone_code: String?
    let avatar: String
    let type: String
    let completed_profile: Bool
    let gender: String?
    let birthdate: String?
    let online_until_minutes: Int?
    let unread_notifications_count: Int?
    let bio: String?
    let specialities: [Speciality]?
    let categories: [Category]?
    let certificates: [Certificate]?
    let experiences: [Experience]?
    let slug: String
    let meeting_preferences: ConsultantMeetingPreferences?
    let country: Country?
    let accounts: UserSocialAccounts?
    let session_cost: Int?
}

struct UserSocialAccounts: Codable {
    let twitter: String
    let linkedin: String
}
