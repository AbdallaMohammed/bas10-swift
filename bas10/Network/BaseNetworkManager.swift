import Foundation
import Alamofire

class BaseNetworkManager {
    let session: Session = .default
    
    func getParamsEncoded(params: Encodable?) -> Parameters? {
        guard let params = params else { return nil }
        
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        let data = try! encoder.encode(params)
        let encodedParams = try! JSONSerialization.jsonObject(with: data, options: []) as? Parameters
        return encodedParams
    }
    
    func handleFailure(error: Error, response: AFDataResponse<Data>, completion: @escaping (Result<Data, Errors>) -> Void) {
        if let httpResponse = response.response, httpResponse.statusCode == 401 {
            self.handleUnauthorizedAccessError()
            completion(.failure(Errors.unauthorizedAccess))
        } else if let data = response.data {
            do {
                let errorResponse = try JSONDecoder().decode(ErrorResponse.self, from: data)
                let errorMessage = errorResponse.message
                completion(.failure(.serverError(errorMessage)))
            } catch {
                completion(.failure(.networkError(error)))
            }
        } else {
            completion(.failure(.networkError(error)))
        }
    }
    
    func handleUnauthorizedAccessError() {
        Task { @MainActor in
            try await AuthenticationManager.shared.logout()
        }
    }
}
