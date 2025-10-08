import SwiftUI

struct ProjectFreeSessionLabel: View {
    var body: some View {
        HStack(spacing: 8) {
            Image("icon_warning_circle_fill")
                .resizable()
                .frame(width: 20, height: 20)
                .foregroundColorBasedOnTheme()
            
            Text("الجلسة الحالية هي المجانية 10 دقائق ⏱️.")
                .font(.alexandria12)
                .foregroundColor(.darkGray)
        }
        .padding(.vertical, 7)
        .padding(.horizontal, 9)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .clipShape(Capsule())
    }
}

#Preview {
    ProjectFreeSessionLabel()
}
