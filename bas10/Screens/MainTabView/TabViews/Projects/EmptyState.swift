import SwiftUI

struct EmptyState: View {
    var title: String
    var content: String
    var typeDescription: String
    var icon: String = "icon_tree_custom"
    
    var body: some View {
        VStack {
            Text(typeDescription)
                .font(.alexandria10)
                .foregroundColor(.mainGray)
                .multilineTextAlignment(.center)
            
            Spacer()
            
            VStack(spacing: 16) {
                Image(icon)
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColorBasedOnTheme()
                
                VStack(spacing: 8) {
                    Text(title)
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                    
                    Text(content)
                        .font(.alexandria12)
                        .foregroundColor(.fromHexString("#5C5F5D"))
                        .multilineTextAlignment(.center)
                        .frame(width: 250)
                }
            }
        }
        .frame(maxHeight: .infinity)
    }
}

