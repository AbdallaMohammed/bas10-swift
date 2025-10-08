import SwiftUI

struct ExtensionRequestGroup: View {
    let project: Project
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    private var showExtensionRequestAlert: Bool {
        extensionViewModel.canShowCustomerExtensionAlert()
    }
    
    private var showExtensionIncomingCard: Bool {
        extensionViewModel.showExtensionIncomingRequest
    }
    
    private var showExtensionRejectedCard: Bool {
        extensionViewModel.showExtensionRequestRejectedAlert
    }
    
    private var showExtensionAcceptedCard: Bool {
        extensionViewModel.showExtensionRequestAcceptedAlert
    }
    
    init(project: Project, extensionViewModel: ExtensionViewModel) {
        self.project = project
        self.extensionViewModel = extensionViewModel
    }
    
    var body: some View {
        Group {
            SendExtensionRequestCard(
                price: project.extension_price,
                extensionViewModel: extensionViewModel
            )
            .offset(y: getYOffsetValue(showExtensionRequestAlert))
            
            ExtensionRequestIncomingCard(extensionViewModel: extensionViewModel)
                .offset(y: getYOffsetValue(showExtensionIncomingCard))
            
            ExtensionRequestRejectedCard(extensionViewModel: extensionViewModel)
                .offset(y: getYOffsetValue(showExtensionRejectedCard))
            
            ExtensionRequestAcceptedCard(extensionViewModel: extensionViewModel)
                .offset(y: getYOffsetValue(showExtensionAcceptedCard))
        }
        .animation(.interpolatingSpring(
            mass: 1.0,
            stiffness: 100.0,
            damping: 20,
            initialVelocity: 0
        ))
        .padding(.horizontal, 8)
    }
    
    private func getYOffsetValue(_ bool: Bool) -> CGFloat {
        return (
            bool
            ? 56
            : -UIScreen.main.bounds.height
        )
    }
}
