import SwiftUI

struct ScheduleItem: View {
    var isFirst: Bool
    
    @Binding var fromTime: Date
    @Binding var toTime: Date
    
    var onNew: () -> Void
    var onDelete: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            HStack(spacing: 4) {
                ScheduleDayTimeInput(
                    label: "من",
                    time: $fromTime
                )
                
                ScheduleDayTimeInput(
                    label: "إلى",
                    time: $toTime
                )
            }
            .frame(maxWidth: .infinity)
            
            Button(action: onDelete, label: {
                Image("icon_trash")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.mainRed)
            })
        }
    }
}
