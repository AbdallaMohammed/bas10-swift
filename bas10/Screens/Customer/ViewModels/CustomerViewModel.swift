import Foundation

@MainActor
class CustomerViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var profile: Customer? = nil
    
    public func getCustomer(customerId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await CustomerService.show(customerId: customerId)
            profile = res.data
        } catch {
            print(error)
        }
    }
}
