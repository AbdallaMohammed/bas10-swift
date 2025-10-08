import Foundation
import Alamofire

enum ProfileEndpoints: Endpoint {
    case deleteAccount
    case projectCounts(type: String)
    case meetingPreferences(
        useVideo: Bool,
        meetingGender: Bool,
        cost: Int,
        freeSession: Bool
    )
    case profileStatistics(type: String)
    
    var method: HTTPMethod {
        switch self {
        case .deleteAccount, .meetingPreferences:
            return .post
        case .profileStatistics, .projectCounts:
            return .get
        }
    }
    
    var path: String {
        switch self {
        case .profileStatistics:
            return "/profile/statistics"
        case .projectCounts:
            return "/profile/statistics/counts"
        case .deleteAccount:
            return "/profile/delete/permenant"
        case .meetingPreferences:
            return "/profile/meeting_preferences"
        }
    }
    
    var urlParameters: [String : String?] {
        switch self {
        case .profileStatistics(let type):
            return ["type": type]
        case .projectCounts(let type):
            return ["type": type]
        default:
            return [:]
        }
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .meetingPreferences(
            let useVideo,
            let meetingGender,
            let cost,
            let freeSession
        ):
            return [
                "video": useVideo ? 1 : 0,
                "meeting_gender": meetingGender ? 1 : 0,
                "cost": cost,
                "free_session": freeSession ? 1 : 0,
            ]
        default:
            return nil
        }
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
