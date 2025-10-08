import Foundation
import Alamofire

enum ProjectEndpoints: Endpoint {
    case list(filter: ProjectFilter, page: Int)
    case show(projectId: Int)
    case create(
        name: String,
        description: String,
        attachments: [String],
        consultants: [Int],
        specialities: [Int],
        categories: [Int],
        startAt: String,
        duration: Double,
        isVideoType: Bool,
        freeSession: Bool
    )
    case next(userType: String)

    var method: HTTPMethod {
        switch self {
        case .list, .show, .next:
            return .get
        case .create:
            return .post
        }
    }

    var path: String {
        switch self {
        case .list:
            return "/projects"
        case .show(let projectId):
            return "/projects/\(projectId)"
        case .next:
            return "/projects/next"
        case .create:
            return "/projects"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let filter, let page):
            return ["type": filter.getOrDefaultType(), "user_type": filter.getOrDefaultUserType(), "page": String(page)]
        case .next(let userType):
            return ["user_type": userType]
        default:
            return [:]
        }
    }

    var bodyParameters: Encodable? {
        switch self {
        case .create(
            let name,
            let description,
            let attachments,
            let consultants,
            let specialities,
            let categories,
            let startAt,
            let duration,
            let isVideoType,
            let freeSession
        ):
            return ProjectBody(
                name: name,
                description: description,
                attachments: attachments,
                consultants: consultants,
                specialities: specialities,
                categories: categories,
                start_at: startAt,
                duration: duration,
                is_video_type: isVideoType,
                free_session: freeSession
            )
        default:
            return nil
        }
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
