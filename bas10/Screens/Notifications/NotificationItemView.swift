import SwiftUI

struct NotificationItemView: View {
    var notification: Notification
    
    var body: some View {
        HStack(spacing: 16) {
            AvatarView(
                url: notification.user.avatar,
                placeholder: Image(systemName: "person.circle.fill"),
                size: 56,
                bgColor: .clear
            )
            
            VStack(spacing: 8) {
                HStack {
                    Text(notification.title)
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    if !notification.is_read {
                        Circle()
                            .fill(Color.mainRed)
                            .frame(width: 10, height: 10)
                    }
                }
                
                HStack {
                    Text(notification.body)
                        .font(.alexandria12)
                        .foregroundColor(.mainGray)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(notification.created_at_formated)
                        .font(.alexandria10)
                        .foregroundColor(.mainGray)
                }
            }
        }
        .padding(.vertical, 8)
    }
}
