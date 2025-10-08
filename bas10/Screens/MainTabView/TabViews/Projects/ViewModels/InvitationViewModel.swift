import Foundation

@MainActor
class InvitationViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var isAccepted: Bool = false
    
    public func accept(projectId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await InvitationService.accept(projectId: projectId)
            isAccepted = true
        } catch {
            print(error)
        }
    }
    
    public func reject(projectId: Int, reasonTitle: String, reason: String) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await InvitationService.reject(projectId: projectId, reasonTitle: reasonTitle, reason: reason)
        } catch {
            print(error)
        }
    }
}
