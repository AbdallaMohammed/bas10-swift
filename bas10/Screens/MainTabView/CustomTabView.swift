import SwiftUI
import AutoResizingSheet

struct CustomTabView: View {
    @Binding var tabSelection: Tab
    let availableTabs: [Tab]
    let authenticationManager: AuthenticationManager
    
    @State private var isSheetPresented: Bool = false
    @State private var isSuccessSheetPresented: Bool = false
    
    var body: some View {
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 5), alignment: .center) {
            ForEach(availableTabs, id: \.self) { tab in
                if tab == .available && authenticationManager.isOnline() {
                    OnlineMinutesButton(
                        authenticationManager: authenticationManager,
                        action: { isSheetPresented.toggle() }
                    )
                } else {
                    TabItem(
                        tab: tab,
                        isSelected: tabSelection == tab,
                        action: {
                            if tab == .available {
                                isSheetPresented.toggle()
                            } else {
                                tabSelection = tab
                            }
                        }
                    )
                }
            }
        }
        .padding(.horizontal, 5)
        .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
        .autoResizingSheet(isPresented: $isSheetPresented) {
            AvailableScreen(
                authenticationManager: authenticationManager,
                isPresented: $isSheetPresented,
                isSuccessSheetPresented: $isSuccessSheetPresented
            )
        }
        .autoResizingSheet(isPresented: $isSuccessSheetPresented) {
            AvailableSuccessSheet(
                authenticationManager: authenticationManager,
                isPresented: $isSuccessSheetPresented
            )
        }
    }
}
