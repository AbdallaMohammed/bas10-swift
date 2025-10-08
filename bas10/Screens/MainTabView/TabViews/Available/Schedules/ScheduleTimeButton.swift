import SwiftUI

struct ScheduleTimeButton: View {
    var title: String
    var content: String
    var onClick: () -> Void
    
    var body: some View {
        Button(action: onClick, label: {
            VStack(spacing: 8) {
                Text(title)
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
                
                Text(content)
                    .font(.alexandria16)
                    .foregroundColor(.mainGreen)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 30)
            .background(Color.lightGreen)
            .clipShape(RoundedCorner(radius: 16))
        })
    }
}
