import SwiftUI
import Routing

enum RootRoute: Routable {
    case authentication(type: String = "customer")
    
    var body: some View {
        switch self {
        case .authentication(let type):
            AuthenticationScreen(type: type)
        }
    }
}
