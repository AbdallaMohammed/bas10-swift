import Foundation
import SwiftUIRouter

@MainActor
class AppCoordinator: ObservableObject {
    private var navigator: Navigator?
    
    @Published var deepLinkQueue: [String] = []
    private var isReady = false
    
    func handleDeepLink(url: URL) {
        let fullPath = "/" + (url.host ?? "") + url.path
        print("Received deep link:", fullPath)

        if isReady {
            navigate(to: fullPath)
        } else {
            deepLinkQueue.append(fullPath)
        }
    }
    
    func hasQueue() -> Bool {
        return !deepLinkQueue.isEmpty
    }
    
    func setReadyAndFlushQueue() {
        isReady = true
        print("Flushing deep link queue:", deepLinkQueue)

        for path in deepLinkQueue {
            navigate(to: path)
        }

        deepLinkQueue.removeAll()
    }
    
    private func navigate(to path: String) {
        print("Navigating to:", path)
        navigator?.navigate(path)
    }
    
    func setNavigator(navigator: Navigator) {
        self.navigator = navigator
    }
}
