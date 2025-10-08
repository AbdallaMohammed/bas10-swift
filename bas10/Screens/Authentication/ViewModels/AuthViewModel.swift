import Foundation
import Firebase
import FirebaseAuth
import GoogleSignIn
import CryptoKit
import AuthenticationServices

@MainActor
class AuthViewModel: NSObject, ObservableObject {
    fileprivate var currentNonce: String?
    fileprivate var currentAccountType: String = "customer"
    
    @Published var isLoading: Bool = false
    @Published var isLoggedIn: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var socialAccountType: String = ""
    
    @Published var loggedUserToken: String = ""
    
    private var authenticationManager = AuthenticationManager.shared
    
    func signInWithGoogle(type: String) async throws {
        guard let clientId = FirebaseApp.app()?.options.clientID else { return }
        
        let config = GIDConfiguration(clientID: clientId)
        GIDSignIn.sharedInstance.configuration = config
        
        let response = try await GIDSignIn.sharedInstance.signIn(withPresenting: GooglePresenting.rootViewController)
        
        guard let idToken = response.user.idToken?.tokenString else { return }
        let accessToken = response.user.accessToken.tokenString
        
        let user = try await self.authenticationManager.signInWithGoogle(tokens: GoogleSignInResult(
            idToken: idToken, accessToken: accessToken
        ))
        
        if let refreshToken = user.refreshToken {
            await signInWithSocialAccount(accessToken: refreshToken, type: type)
        }
    }
    
    func signInWithApple(type: String) {
        currentAccountType = type
        let nonce = randomNonceString()
        currentNonce = nonce
        let appleIDProvider = ASAuthorizationAppleIDProvider()
        
        let request = appleIDProvider.createRequest()
        
        request.requestedScopes = [.fullName, .email]
        request.nonce = sha256(nonce)
        
        let authorizationController = ASAuthorizationController(authorizationRequests: [request])
        
        authorizationController.delegate = self
        authorizationController.presentationContextProvider = UIApplication.topViewController()
        authorizationController.performRequests()
    }
    
    func signInWithSocialAccount(accessToken: String, type: String = "customer") async {
        errorMessage = ""
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await UserService.loginWithSocialAccount(accessToken: accessToken, type: type)
            
            isLoggedIn = true
            loggedUserToken = res.token
            socialAccountType = res.data.type
            
            await self.loginUser(user: res.data)
        } catch {
            print(error)
        }
    }
    
    func signInWithPhone(type: String, phone: String, phoneCode: String, messageType: String = "whatsapp") async {
        errorMessage = ""
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await UserService.login(
                type: type,
                phone: phone,
                phoneCode: phoneCode,
                messageType: messageType
            )

            isLoggedIn = true
            loggedUserToken = res.token
        } catch {
            print(error)
            errorMessage = (error as! Errors).localizedDescription
        }
    }
    
    func loginUser(user: User) async {
        do {
            try await authenticationManager.logout()
            authenticationManager.login(user: user, token: loggedUserToken)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}

extension AuthViewModel {
    private func randomNonceString(length: Int = 32) -> String {
      precondition(length > 0)
      var randomBytes = [UInt8](repeating: 0, count: length)
      let errorCode = SecRandomCopyBytes(kSecRandomDefault, randomBytes.count, &randomBytes)
      if errorCode != errSecSuccess {
        fatalError(
          "Unable to generate nonce. SecRandomCopyBytes failed with OSStatus \(errorCode)"
        )
      }

      let charset: [Character] =
        Array("0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._")

      let nonce = randomBytes.map { byte in
        // Pick a random character from the set, wrapping around if needed.
        charset[Int(byte) % charset.count]
      }

      return String(nonce)
    }
    
    @available(iOS 13, *)
    private func sha256(_ input: String) -> String {
      let inputData = Data(input.utf8)
      let hashedData = SHA256.hash(data: inputData)
      let hashString = hashedData.compactMap {
        String(format: "%02x", $0)
      }.joined()

      return hashString
    }
}

extension UIViewController: @retroactive ASAuthorizationControllerPresentationContextProviding {
    public func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return self.view.window!
    }
 }

extension AuthViewModel: ASAuthorizationControllerDelegate {
    func authorizationController(controller: ASAuthorizationController, didCompleteWithAuthorization authorization: ASAuthorization) {
        
        guard
            let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential,
            let appleIDToken = appleIDCredential.identityToken,
            let idTokenString = String(data: appleIDToken, encoding: .utf8),
            let nonce = currentNonce else { return }
        
        let tokens = AppleSignInResult(
            token: idTokenString,
            nonce: nonce,
            fullName: appleIDCredential.fullName
        )
        
        Task {
            let user = try await self.authenticationManager.signInWithApple(tokens: tokens)
            
            if let refreshToken = user.refreshToken {
                await signInWithSocialAccount(accessToken: refreshToken, type: currentAccountType)
            }
        }
    }
    
    func authorizationController(controller: ASAuthorizationController, didCompleteWithError error: Error) {
        print("Sign in with Apple errored: \(error)")
    }
}
