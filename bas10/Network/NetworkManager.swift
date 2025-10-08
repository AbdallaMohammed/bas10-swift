import Foundation
import Alamofire

class NetworkManager : BaseNetworkManager {
    static let shared = NetworkManager()
    
    private override init() {}
    
    public func request<T : Decodable>(_ api: Endpoint, type: T.Type) async throws -> T {
        let data = try await request(api)
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            throw Errors.decodingError(error)
        }
    }
    
    @discardableResult
    public func request(_ api: Endpoint) async throws -> Data {
        try await withCheckedThrowingContinuation { continuation in
            request(api) { result in
                if case .failure(let error) = result {
                    print(error)
                }
                
                continuation.resume(with: result)
            }
        }
    }
    
    func request(_ api: Endpoint, completion: @escaping (Result<Data, Errors>) -> Void) {
        let authToken = KeyChainStorage.shared.getAuthToken() ?? ""
        
        let baseURL = AppConfig.baseUrl.absoluteString
        let apiVersion = AppConfig.apiVersion
        
        let url = baseURL + "/" + apiVersion + api.path
        
        var headers = api.headers
        headers.add(name: "Accept", value: "application/json")
        
        if !headers.contains(where: { header in header.name == "Authorization" }) {
            headers.add(name: "Authorization", value: "Bearer \(authToken)")
        }
        
        var parameters: [String: String] = [:]
        
        for (key, value) in api.urlParameters {
            if let value = value?.nilIfEmpty {
                parameters[key] = value
            }
        }
        
        var urlComponents = URLComponents(string: url)!
        
        if (!parameters.isEmpty) {
            let queryItems = parameters.map { URLQueryItem(name: $0.key, value: $0.value) }
            urlComponents.queryItems = queryItems
        }
        
        session.request(
            urlComponents,
            method: api.method,
            parameters: getParamsEncoded(params: api.bodyParameters),
            encoding: JSONEncoding.default,
            headers: headers
        )
        .validate()
        .responseData { response in
            switch response.result {
            case .success(let data):
                completion(.success(data))
            case .failure(let error):
                self.handleFailure(error: error, response: response, completion: completion)
            }
        }
    }
    
    public func uploadFile<T : Decodable>(_ api: Endpoint, fileURL: URL, collection: String, type: T.Type) async throws -> T {
        let data = try await uploadFile(api, fileURL: fileURL, collection: collection)
        
        do {
            let decoder = JSONDecoder()
            return try decoder.decode(T.self, from: data)
        } catch {
            throw Errors.decodingError(error)
        }
    }
    
    @discardableResult
    public func uploadFile(_ api: Endpoint, fileURL: URL, collection: String) async throws -> Data {
        try await withCheckedThrowingContinuation { continuation in
            uploadFile(api, fileURL: fileURL, collection: collection) { result in
                if case .failure(let error) = result {
                    print(error)
                }
                
                continuation.resume(with: result)
            }
        }
    }
    
    func uploadFile(_ api: Endpoint, fileURL: URL, collection: String, completion: @escaping (Result<Data, Errors>) -> Void) {
        let authToken = KeyChainStorage.shared.getAuthToken() ?? ""
        let baseURL = AppConfig.baseUrl.absoluteString
        let url = baseURL + "/api" + api.path
        
        var headers = api.headers
        headers.add(name: "Accept", value: "application/json")
        
        if !headers.contains(where: { $0.name == "Authorization" }) {
            headers.add(name: "Authorization", value: "Bearer \(authToken)")
        }
        
        session.upload(multipartFormData: { multipartFormData in
            multipartFormData.append(fileURL, withName: "file")
            multipartFormData.append(collection.data(using: .utf8)!, withName: "collection")
        }, to: url, headers: headers)
        .validate()
        .responseData { response in
            switch response.result {
            case .success(let data):
                completion(.success(data))
            case .failure(let error):
                self.handleFailure(error: error, response: response, completion: completion)
            }
        }
    }
}
