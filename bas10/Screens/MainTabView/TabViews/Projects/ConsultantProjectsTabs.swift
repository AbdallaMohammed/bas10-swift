import SwiftUI

struct ConsultantProjectsTabs: View {
    let selectedTab: Int
    
    var body: some View {
        if selectedTab == 0 {
            SeedingProjectsTab()
        } else if selectedTab == 1 {
            InvitationProjectsTab()
        } else if selectedTab == 2 {
            CompletedProjectsTab()
        } else {
            CancelledProjectsTab()
        }
    }
}

#Preview {
    ConsultantProjectsTabs(selectedTab: 0)
}
