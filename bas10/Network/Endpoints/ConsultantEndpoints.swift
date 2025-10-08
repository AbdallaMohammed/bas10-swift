import Foundation
import Alamofire

enum ConsultantEndpoints: Endpoint {
    case list(filter: ConsultantFilter, page: Int)
    case show(id: Int)
    case ratings(id: Int)
    case schedules(id: Int, date: String)
    case reportProfile(id: Int, title: String, reason: String)

    var method: HTTPMethod {
        switch self {
        case .list, .show, .ratings, .schedules:
            return .get
        case .reportProfile:
            return .post
        }
    }

    var path: String {
        switch self {
        case .list:
            return "/consultants"
        case .show(let id):
            return "/users/\(id)"
        case .ratings(let id):
            return "/users/\(id)/ratings"
        case .schedules(let id, let date):
            return "/users/\(id)/schedules?date=\(date)"
        case .reportProfile(let id, _, _):
            return "/users/\(id)/report"
        }
    }

    var urlParameters: [String : String?] {
        switch self {
        case .list(let filter, let page):
            return [
                "page": String(page),
                "name": filter.name,
                "specialities": filter.getSpecialitiesString(),
                "categories": filter.getCategoriesString(),
                "date": filter.date
            ]
        case .reportProfile(_, let title, let reason):
            return ["title": title, "reason": reason]
        default:
            return [:]
        }
    }

    var bodyParameters: Encodable? {
        return nil
    }

    var headers: HTTPHeaders {
        return [:]
    }
}
