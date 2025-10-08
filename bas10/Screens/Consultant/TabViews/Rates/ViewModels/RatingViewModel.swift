import Foundation

@MainActor
class RatingViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var items: [Rating] = []
    
    public func fetchRatings(consultantId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await ConsultantService.ratings(consultantId: consultantId)
            items = res.data
        } catch {
            print(error)
        }
    }
    
    public func rateProject(
        projectId: Int,
        requestId: Int,
        comment: String,
        communication: Int?,
        quality: Int?,
        experience: Int?
    ) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            try await RatingService.create(
                projectId: projectId,
                requestId: requestId,
                comment: comment,
                communication: communication,
                quality: quality,
                experience: experience
            )
        } catch {
            print(error)
        }
    }
}
