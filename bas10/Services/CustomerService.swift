import Foundation

class CustomerService {
    static func show(customerId: Int) async throws -> DefaultResponse<Customer> {
        try await NetworkManager.shared.request(
            CustomerEndpoints.show(id: customerId),
            type: DefaultResponse<Customer>.self
        )
    }
}
