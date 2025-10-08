import Foundation
import Alamofire

enum AuthEndpoints: Endpoint {
    case login(type: String, phone: String, phoneCode: String, messageType: String)
    case verifyOtp(otpValue: String, token: String)
    case logout
    case update(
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
    )
    case profile
    case loginWithSocialAccount(accessToken: String, type: String)
    case saveFCMToken(token: String)
    case updateSettings(schedules: [ScheduleForm])

    var method: HTTPMethod {
        switch self {
        case .login, .logout, .verifyOtp, .loginWithSocialAccount, .saveFCMToken:
            return .post
        case .update, .updateSettings:
            return .put
        case .profile:
            return .get
        }
    }

    var path: String {
        switch self {
        case .login:
            return "/login"
        case .logout:
            return "/logout"
        case .verifyOtp:
            return "/verification/verify"
        case .update, .profile:
            return "/profile"
        case .loginWithSocialAccount:
            return "/firebase/login"
        case .saveFCMToken:
            return "/profile/update-device-token"
        case .updateSettings:
            return "/profile/settings"
        }
    }

    var urlParameters: [String : String?] {
        return [:]
    }

    var bodyParameters: Encodable? {
        switch self {
        case .login(let type, let phone, let phoneCode, let messageType):
            return LoginBody(type: type, username: phone, phone_code: phoneCode, message_type: messageType)
        case .verifyOtp(let otpValue, _):
            return VerifyOtpBody(code: otpValue)
        case .update(
            let name,
            let email,
            let phone,
            let phoneCode,
            let date,
            let gender,
            let specialities,
            let categories,
            let bio,
            let certificates,
            let experiences,
            let avatar,
            let twitterAccount,
            let linkedinAccount
        ):
            return UpdateProfileBody(
                name: name,
                email: email,
                phone: phone,
                phone_code: phoneCode,
                birthdate: date?.useFormatter(dateFormat: "Y-MM-d", locale: "en"),
                gender: gender,
                specialities: specialities,
                categories: categories,
                bio: bio,
                certificates: certificates,
                experiences: experiences,
                avatar: avatar,
                twitter_account: twitterAccount,
                linkedin_account: linkedinAccount
            )
        case .loginWithSocialAccount(let accessToken, let type):
            return ["access_token": accessToken, "type": type]
        case .saveFCMToken(let token):
            return ["new_fcm_token": token, "device_name": "iPhone"]
        case .updateSettings(let schedules):
            return ["schedules": schedules]
        default:
            return nil
        }
    }

    var headers: HTTPHeaders {
        switch self {
        case .verifyOtp(_, let token):
            return ["Authorization": "Bearer \(token)"]
        default:
            return [:]
        }
    }
}
