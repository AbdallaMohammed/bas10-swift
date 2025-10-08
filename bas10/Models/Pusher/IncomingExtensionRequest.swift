import Foundation

struct IncomingExtensionRequest: Codable {
    let id: Int
    let status: String
    let duration: Int
    
    func isPending() -> Bool {
        return self.status == "pending"
    }
    
    func isAccepted() -> Bool {
        return self.status == "accepted"
    }
    
    func isRejected() -> Bool {
        return self.status == "rejected"
    }
}
