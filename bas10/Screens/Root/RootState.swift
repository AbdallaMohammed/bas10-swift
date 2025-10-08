import Foundation
import Combine

class RootState: ObservableObject {
    static let shared = RootState()

    @Published var fcmToken: String? {
        didSet {
            if fcmToken != oldValue, let fcmToken = fcmToken {
                keyChainStorage.saveFCMToken(fcmToken)
                didUpdate(fcmToken: fcmToken)
            }
        }
    }
    
    @Published var latestVersion: String? = nil
    @Published var whatsappHelpNumber: String? = nil
    @Published var smsAuthEnabled: Bool = false
    
    let keyChainStorage = KeyChainStorage.shared
    
    private init() {
        //
    }
    
    private func didUpdate(fcmToken: String?) {
        if let fcmToken {
            Task {
                try await UserService.saveFCMToken(token: fcmToken)
            }
        }
    }
    
    func forceUpdate() {
        didUpdate(fcmToken: fcmToken)
    }
}
