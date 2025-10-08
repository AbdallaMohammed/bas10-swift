import SwiftUI

struct RoomCardView: View {
    var room: Room
    
    var body: some View {
        HStack(spacing: 8) {
            AvatarView(
                url: room.avatar,
                placeholder: Image(systemName: "person.circle.fill"),
                size: 56,
                bgColor: .clear
            )
            
            HStack(alignment: .top) {
                VStack(spacing: 8) {
                    Text(room.name)
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    
                    Text(room.lastMessage?.getMessageBody() ?? "-")
                        .font(.alexandria12)
                        .foregroundColor(.mainGray)
                        .lineLimit(1)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                Spacer()
                
                Text(room.lastMessage?.created_at_formatted ?? room.created_at_formatted)
                    .font(.alexandria12)
                    .foregroundColor(.mainGray)
            }
        }
    }
}
