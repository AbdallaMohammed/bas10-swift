import Foundation

class SpecialityService {
    static func list(page: Int) async throws -> DefaultResponse<[Speciality]> {
        try await NetworkManager.shared.request(
            SpecialityEndpoints.list(page: page),
            type: DefaultResponse<[Speciality]>.self
        )
    }
}
