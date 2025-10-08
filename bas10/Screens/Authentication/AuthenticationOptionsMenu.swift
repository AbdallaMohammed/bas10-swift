import SwiftUI

struct AuthenticationOptionsMenu: View {
    @Binding var type: String
    
    @State var selectedIndex: Int = 0
    
    let accounts = [
        ("حساب باذر", "icon_plant_fill"),
        ("حساب بستاني", "icon_tree_square_fill")
    ]
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .frame(width: (UIScreen.main.bounds.width / 2) - 18, height: 34)
                .offset(x: selectedIndex == 0 ? ((UIScreen.main.bounds.width / 4) - 10) * -1 : (UIScreen.main.bounds.width / 4) - 10)
                .animation(.easeInOut(duration: 0.3), value: selectedIndex)
            
            HStack(spacing: 16) {
                ForEach(accounts.indices, id: \.self) { index in
                    Spacer()
                    AccountOptionView(
                        title: accounts[index].0,
                        icon: accounts[index].1,
                        isSelected: selectedIndex == index,
                        type: type
                    )
                    .onTapGesture {
                        selectedIndex = index
                        
                        type = index == 0 ? "customer" : "consultant"
                    }
                    Spacer()
                }
            }
            .frame(maxWidth: .infinity)
        }
        .padding(2)
        .frame(height: 40)
        .backgroundBasedOnType(type, colors: [.lightPurple, .lightGreen])
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
