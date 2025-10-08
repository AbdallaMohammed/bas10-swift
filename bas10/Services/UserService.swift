import Foundation

class UserService {
    static func login(type: String, phone: String, phoneCode: String, messageType: String) async throws -> ResponseWithToken<User> {
        try await NetworkManager.shared.request(
            AuthEndpoints.login(type: type, phone: phone, phoneCode: phoneCode, messageType: messageType),
            type: ResponseWithToken<User>.self
        )
    }
    
    static func verifyOtp(otpValue: String, token: String) async throws -> DefaultResponse<User> {
        try await NetworkManager.shared.request(
            AuthEndpoints.verifyOtp(otpValue: otpValue, token: token),
            type: DefaultResponse<User>.self
        )
    }
    
    static func logout() async throws -> Void {
        try await NetworkManager.shared.request(
            AuthEndpoints.logout
        )
    }
    
    static func update(
        name: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        phoneCode: String? = nil,
        date: Date? = nil,
        gender: String? = nil,
        specialities: [Int]? = nil,
        categories: [Int]? = nil,
        bio: String? = nil,
        certificates: [CertificateInput]? = nil,
        experiences: [ExperienceInput]? = nil,
        avatar: String? = nil,
        twitterAccount: String? = nil,
        linkedinAccount: String? = nil
    ) async throws -> DefaultResponse<User> {
        try await NetworkManager.shared.request(
            AuthEndpoints.update(
                name: name,
                email: email,
                phone: phone,
                phoneCode: phoneCode,
                date: date,
                gender: gender,
                specialities: specialities,
                categories: categories,
                bio: bio,
                certificates: certificates,
                experiences: experiences,
                avatar: avatar,
                twitterAccount: twitterAccount,
                linkedinAccount: linkedinAccount
            ),
            type: DefaultResponse<User>.self
        )
    }
    
    static func updateSettings(schedules: [ScheduleForm]) async throws -> Void {
        try await NetworkManager.shared.request(
            AuthEndpoints.updateSettings(schedules: schedules)
        )
    }
    
    static func profile() async throws -> DefaultResponse<User> {
        try await NetworkManager.shared.request(
            AuthEndpoints.profile,
            type: DefaultResponse<User>.self
        )
    }
    
    static func loginWithSocialAccount(accessToken: String, type: String = "customer") async throws -> ResponseWithToken<User> {
        try await NetworkManager.shared.request(
            AuthEndpoints.loginWithSocialAccount(accessToken: accessToken, type: type),
            type: ResponseWithToken<User>.self
        )
    }
    
    static func saveFCMToken(token: String) async throws -> Void {
        try await NetworkManager.shared.request(
            AuthEndpoints.saveFCMToken(token: token)
        )
    }
    
    static func deleteAccount() async throws {
        try await NetworkManager.shared.request(
            ProfileEndpoints.deleteAccount
        )
    }
    
    static func updateMeetingPreferences(useVideo: Bool, meetingGender: Bool, cost: Int, freeSession: Bool) async throws {
        try await NetworkManager.shared.request(
            ProfileEndpoints.meetingPreferences(
                useVideo: useVideo,
                meetingGender: meetingGender,
                cost: cost,
                freeSession: freeSession
            )
        )
    }
}
