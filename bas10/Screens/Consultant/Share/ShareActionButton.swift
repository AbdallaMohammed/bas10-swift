import SwiftUI

struct ShareActionButton: View {
    var text: String
    var icon: String
    
    var action: () -> Void
    
    var body: some View {
        Button(action: action, label: {
            VStack(spacing: 8) {
                Image(icon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
                    .padding(16)
                    .background(Color.fromHexString("#E1E3E0"))
                    .clipShape(Circle())
                
                Text(text)
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
            }
        })
    }
}
