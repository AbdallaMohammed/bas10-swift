import Foundation

@MainActor
class ProfileViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    
    public func deleteAccount() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await UserService.deleteAccount()
        } catch {
            print(error)
        }
    }
}
