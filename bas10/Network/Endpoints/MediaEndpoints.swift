import Foundation
import Alamofire

enum MediaEndpoints: Endpoint {
    case upload
    case listMedia(projectId: Int)
    
    var method: HTTPMethod {
        switch self {
        case .upload:
            return .post
        case .listMedia:
            return .get
        }
    }
    
    var path: String {
        switch self {
        case .upload:
            return "/uploader/media/upload"
        case .listMedia(let projectId):
            return "/projects/\(projectId)/attachments"
        }
    }
    
    var urlParameters: [String : String?] {
        return [:]
    }
    
    var bodyParameters: Encodable? {
        return nil
    }
    
    var headers: HTTPHeaders {
        return [:]
    }
}

