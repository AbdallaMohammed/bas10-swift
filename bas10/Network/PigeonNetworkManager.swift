import Foundation
import Combine
import Pigeon
import Alamofire

class PigeonNetworkManager : BaseNetworkManager {
    static let shared = PigeonNetworkManager()
    
    func createQuery<Input, T: Decodable>(
        key: QueryKey,
        pollingBehavior: Query<Input, T>.PollingBehavior = .pollEvery(15),
        endpoint: @escaping (Input) -> Endpoint
    ) -> Query<Input, T> {
        Query<Input, T>(
            key: key,
            pollingBehavior: pollingBehavior,
            fetcher: { input in
                self.fetchPublisher(for: endpoint(input))
            }
        )
    }

    func createQuery<Input, T: Decodable>(
        key: QueryKey,
        pollingBehavior: Query<Input, T>.PollingBehavior = .pollEvery(15),
        endpoint: @escaping (Input) -> Endpoint,
        cacheExpiresAfter: TimeInterval = 1000
    ) -> Query<Input, T> {
        Query<Input, T>(
            key: key,
            pollingBehavior: pollingBehavior,
            cache: InMemoryQueryCache.shared,
            cacheConfig: QueryCacheConfig(
                invalidationPolicy: .expiresAfter(cacheExpiresAfter),
                usagePolicy: .useInsteadOfFetching
            ),
            fetcher: { input in
                self.fetchPublisher(for: endpoint(input))
            }
        )
    }
    
    func createPaginatedQuery<Input, T: Decodable>(
        key: QueryKey,
        endpoint: @escaping (Input, Int) -> Endpoint
    ) -> PaginatedQuery<Input, OneNumericPaginatedQueryKey, T> {
        PaginatedQuery<Input, OneNumericPaginatedQueryKey, T>(
            key: key,
            firstPage: OneNumericPaginatedQueryKey(
                current: 1
            ),
            fetcher: { (input, page) in
                self.fetchSequencePublisher(for: endpoint(input, page.current))
            }
        )
    }
    
    func createMutation<Input, T: Decodable>(
        endpoint: @escaping (Input) -> Endpoint
    ) -> Mutation<Input, T> {
        Mutation<Input, T>(
            fetcher: { input in
                self.fetchPublisher(for: endpoint(input))
            }
        )
    }
    
    private func makeDataRequest(for endpoint: Endpoint) -> DataRequest {
        let authToken = KeyChainStorage.shared.getAuthToken() ?? ""
        
        let baseURL = AppConfig.baseUrl.absoluteString
        let apiVersion = AppConfig.apiVersion
        
        let url = baseURL + "/" + apiVersion + endpoint.path

        var headers = endpoint.headers
        headers.add(name: "Accept", value: "application/json")
        if !headers.contains(where: { $0.name == "Authorization" }) {
            headers.add(name: "Authorization", value: "Bearer \(authToken)")
        }
        
        var parameters: [String: String] = [:]
        
        for (key, value) in endpoint.urlParameters {
            if let value = value?.nilIfEmpty {
                parameters[key] = value
            }
        }

        var urlComponents = URLComponents(string: url)!
        if (!parameters.isEmpty) {
            let queryItems = parameters.map { URLQueryItem(name: $0.key, value: $0.value) }
            urlComponents.queryItems = queryItems
        }

        return session.request(
            urlComponents,
            method: endpoint.method,
            parameters: getParamsEncoded(params: endpoint.bodyParameters),
            encoding: JSONEncoding.default,
            headers: headers
        )
    }
    
    private func fetchPublisher<T: Decodable>(for endpoint: Endpoint) -> AnyPublisher<T, Error> {
        return makeDataRequest(for: endpoint)
            .publishDecodable(type: T.self)
            .value()
            .mapError { error -> Error in
                print("Error occurred: \(error) \(endpoint.path)")
                return error
            }
            .eraseToAnyPublisher()
    }
    
    private func fetchSequencePublisher<T: Decodable & Encodable>(for endpoint: Endpoint) -> AnyPublisher<T, Error> {
        return makeDataRequest(for: endpoint)
            .publishDecodable(type: DefaultResponse<T>.self)
            .value()
            .map { $0.data }
            .mapError { error -> Error in
                print("Error occurred: \(error) \(endpoint.path)")
                return error
            }
            .eraseToAnyPublisher()
    }
}
