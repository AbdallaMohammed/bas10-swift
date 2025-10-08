import SwiftUI
import SwiftUIRouter

struct ScheduleButton: View {
    @EnvironmentObject private var navigator: Navigator
    
    var authenticationManager = AuthenticationManager.shared
    
    var schedule: Schedule
    var action: () -> Void
    
    var body: some View {
        Group {
            Button(action: {
                if authenticationManager.isAuthenticated {
                    if authenticationManager.user?.completed_profile == true {
                        action()
                    } else {
                        navigator.navigate("/complete-profile")
                    }
                } else {
                    navigator.navigate("/auth")
                }
            }, label: {
                Text("\(schedule.to_time) - \(schedule.from_time)")
                    .foregroundColor(schedule.getSelectedScheduleColor())
                    .padding(14)
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    .roundedCornerWithBorder(
                        lineWidth: 1,
                        borderColor: schedule.getSelectedScheduleColor(),
                        radius: 16,
                        corners: .allCorners
                    )
            })
        }
    }
}
