import SwiftUI
import AutoResizingSheet

struct SettingsShareSheetButton: View {
    var user: User
    @State var isShareSheetPresented: Bool = false
    
    var body: some View {
        Group {
            RoundedSettingsIcon(iconName: "icon_export_fill", action: {
                isShareSheetPresented = true
            })
        }
        .autoResizingSheet(isPresented: $isShareSheetPresented) {
            ShareBottomSheet(
                consultantSlug: user.slug,
                consultantAvatar: user.avatar,
                consultantName: user.name,
                isPresented: $isShareSheetPresented
            )
        }
    }
}
