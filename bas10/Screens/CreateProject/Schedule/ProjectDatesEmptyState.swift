import SwiftUI

struct ProjectDatesEmptyState: View {
    var body: some View {
        VStack(spacing: 16) {
            Image("icon_stopwatch")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.mainPurple)
            
            Text("لا توجد اوقات متاحة اليوم")
                .font(.alexandria16)
                .foregroundColor(.darkGray)
        }
        .padding(.vertical, 40)
    }
}

#Preview {
    ProjectDatesEmptyState()
}
