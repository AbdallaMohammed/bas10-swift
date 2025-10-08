import SwiftUI

struct ScheduleEmptyState: View {
    var body: some View {
        VStack(spacing: 16) {
            Image("icon_stopwatch")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.mainGreen)
            
            VStack(spacing: 8) {
                Text("لم يتم تحديد ايام حتي الان!")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
                
                Text("يرجى اختيار يوم من أيام الأسبوع لتحديد الأوقات المتاحة")
                    .font(.alexandria14)
                    .foregroundColor(.mainGray)
                    .multilineTextAlignment(.center)
                    .frame(width: 250)
            }
        }
    }
}

#Preview {
    ScheduleEmptyState()
}
