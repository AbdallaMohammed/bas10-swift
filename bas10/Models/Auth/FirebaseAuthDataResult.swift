import Foundation
import FirebaseAuth

struct FirebaseAuthDataResult {
    let uid: String
    let email: String?
    let photoUrl: String?
    let refreshToken: String?
    
    init(user: FirebaseAuth.User) async throws {
        self.uid = user.uid
        self.email = user.email
        self.photoUrl = user.photoURL?.absoluteString
        
        self.refreshToken = try await user.getIDTokenResult(forcingRefresh: false).token
    }
}
