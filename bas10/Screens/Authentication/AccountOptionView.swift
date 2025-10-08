import SwiftUI

struct AccountOptionView: View {
    let title: String
    let icon: String
    let isSelected: Bool
    
    let type: String
    
    var body: some View {
        HStack(alignment: .center, spacing: 8) {
             Image(icon)
                 .resizable()
                 .frame(width: 20, height: 20)
                 .foregroundColor(isSelected ? colorBasedOnType(type) : .gray)
             
             Text(title)
                .font(.alexandria14)
                .foregroundColor(isSelected ? colorBasedOnType(type) : .gray)
         }
         .animation(.easeInOut(duration: 0.3), value: isSelected)
    }
}
