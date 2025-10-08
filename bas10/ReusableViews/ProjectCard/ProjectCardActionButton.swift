import SwiftUI

struct ProjectCardActionButton: View {
    var iconName: String
    var isPrimary: Bool = true
    var isDefaultDesign: Bool = false
    
    var text: String = ""
    
    var body: some View {
        HStack(spacing: 4) {
            Image(iconName)
                .resizable()
                .frame(width: 24, height: 24)
            
            if !text.isEmpty {
                Text(text)
                    .font(.alexandria14)
                    .foregroundColor(isDefaultDesign ? .white : colorBasedOnTheme())
            }
        }
        .padding(8)
        .background(!isDefaultDesign && isPrimary ? .white : .clear)
        .foregroundColor(!isDefaultDesign && isPrimary ? colorBasedOnTheme() : .white)
        .clipShape(Capsule())
    }
}
