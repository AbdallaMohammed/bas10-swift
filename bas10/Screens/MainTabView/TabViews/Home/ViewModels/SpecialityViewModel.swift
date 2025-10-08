import Foundation

@MainActor
class SpecialityViewModel: PaginationManager<Speciality> {
    override func fetchPage(page: Int) async throws -> [Speciality] {
        let res = try await SpecialityService.list(page: page)
        return res.data
    }
}
