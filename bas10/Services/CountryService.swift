import Foundation

class CountryService {
    static func list(name: String) async throws -> DefaultResponse<[Country]> {
        try await NetworkManager.shared.request(
            CountryEndpoints.list(name: name),
            type: DefaultResponse<[Country]>.self
        )
    }
}
