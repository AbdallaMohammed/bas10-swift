import SwiftUI

struct TabItem: View {
    var tab: Tab
    var isSelected: Bool = false
    var action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
        }, label: {
            VStack(alignment: .center, spacing: tab == .available ? 5 : 10) {
                Image(tab.icon(isActive: isSelected, isCustomer: UserPreferences.shared.isCustomerTheme))
                    .resizable()
                    .frame(width: tab == .available ? 40 : 24, height: tab == .available ? 40 : 24)
                    .tint(isSelected ? colorBasedOnTheme() : Color.mainGray)
                
                Text(tab.title)
                    .foregroundColor(isSelected ? colorBasedOnTheme() : Color.mainGray)
                    .font(Font.alexandria10)
            }
            .padding(.top, tab == .available ? 8 : 15)
        })
    }
}

struct TabItem_Previews: PreviewProvider {
    static var previews: some View {
        TabItem(tab: Tab.home, action: {})
    }
}
