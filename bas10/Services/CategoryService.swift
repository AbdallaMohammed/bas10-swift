import Foundation

class CategoryService {
    static func list(specialities: [Int], consultantId: Int = 0) async throws -> DefaultResponse<[Category]> {
        try await NetworkManager.shared.request(
            CategoryEndpoints.list(specialities: specialities, consultantId: consultantId),
            type: DefaultResponse<[Category]>.self
        )
    }
    
    static func create(name: String, specialityId: Int) async throws -> DefaultResponse<Category> {
        try await NetworkManager.shared.request(
            CategoryEndpoints.create(name: name, specialityId: specialityId),
            type: DefaultResponse<Category>.self
        )
    }
}
