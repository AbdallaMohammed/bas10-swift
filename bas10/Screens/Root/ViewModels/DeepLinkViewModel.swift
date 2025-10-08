import Foundation

class DeepLinkViewModel: ObservableObject {
    @Published var navigateToConsultantDetails: Bool = false
    @Published var consultantId: Int? = nil
    
    func handle(_ url: URL) {
        let path = url.path
        
        if let idString = path.split(separator: "/").last, let id = Int(idString) {
            consultantId = id
            navigateToConsultantDetails = true
        }
    }
    
    func reset() {
        navigateToConsultantDetails = false
        consultantId = nil
    }
}
