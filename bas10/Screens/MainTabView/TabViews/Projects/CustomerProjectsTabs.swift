import SwiftUI

struct CustomerProjectsTabs: View {
    let selectedTab: Int
    
    var body: some View {
        if selectedTab == 0 {
            WaitingProjectsTab()
        } else if selectedTab == 1 {
            CompletedProjectsTab()
        } else {
            CancelledProjectsTab()
        }
    }
}

#Preview {
    CustomerProjectsTabs(selectedTab: 0)
}
