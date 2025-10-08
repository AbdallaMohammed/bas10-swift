import Foundation
import Alamofire

enum RatingEndpoints: Endpoint {
    case create(
        projectId: Int,
        requestId: Int,
        comment: String,
        communication: Int?,
        quality: Int?,
        experience: Int?
    )
    
    var method: HTTPMethod {
        switch self {
        case .create:
            return .post
        }
    }
    
    var path: String {
        switch self {
        case .create(let projectId, _, _, _, _, _):
            return "/projects/\(projectId)/ratings"
        }
    }
    
    var urlParameters: [String : String?] {
        return [:]
    }
    
    var bodyParameters: Encodable? {
        switch self {
        case .create(_, let requestId, let comment, let communication, let quality, let experience):
            return RatingBody(
                ratings: [requestId: RatingContentBody(
                    comment: comment,
                    communication: communication,
                    quality: quality,
                    experience: experience
                )]
            )
        }
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}


