import Foundation

struct UpdateProfileBody: Encodable {
    let name: String?
    let email: String?
    let phone: String?
    let phone_code: String?
    let birthdate: String?
    let gender: String?
    let specialities: [Int]?
    let categories: [Int]?
    let bio: String?
    let certificates: [CertificateInput]?
    let experiences: [ExperienceInput]?
    let avatar: String?
    let twitter_account: String?
    let linkedin_account: String?
}
