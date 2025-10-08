import Foundation
import Alamofire

enum NotificationEndpoints: Endpoint {
    case list(page: Int)
    case settings
    case updateSettings(settings: [NotificationSetting])
    case delete(notificationId: String)
    
    var method: HTTPMethod {
        switch self {
        case .list:
            return .get
        case .settings:
            return .get
        case .updateSettings:
            return .put
        case .delete:
            return .delete
        }
    }

    var path: String {
        switch self {
        case .list:
            return "/notifications"
        case .settings, .updateSettings:
            return "/notifications/settings"
        case .delete(let notificationId):
            return "/notifications/\(notificationId)"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let page):
            return ["page": String(page)]
        default:
            return [:]
        }
    }

    var bodyParameters: Encodable? {
        switch self {
        case .updateSettings(let settings):
            return NotificationSettingsBody(notify: Dictionary(
                uniqueKeysWithValues: settings.map { item in
                    (
                        item.key,
                        NotificationSettingBody(database: item.database, mail: item.mail, webpush: item.webpush, firebase: item.firebase)
                    )
                }
            ))
        default:
            return nil
        }
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
