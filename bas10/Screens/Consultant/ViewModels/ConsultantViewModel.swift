import Foundation

@MainActor
class ConsultantViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var profile: Consultant? = nil
    
    public func getConsultant(consultantId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await ConsultantService.show(consultantId: consultantId)
            profile = res.data
        } catch {
            print(error)
        }
    }
    
    public func reportConsultant(
        consultantId: Int,
        title: String,
        reason: String
    ) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await ConsultantService.reportProfile(
                consultantId: consultantId,
                title: title,
                reason: reason
            )
        } catch {
            print(error)
        }
    }
}
