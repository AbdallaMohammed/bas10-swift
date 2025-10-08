import Foundation

struct AppleSignInResult {
    let token: String
    let nonce: String
    let fullName: PersonNameComponents?
}
