import SwiftUI

struct ParticipantStatusView: View {
    let status: String
    let statusColor: Color
    
    var body: some View {
        HStack(spacing: 4) {
            Circle()
                .fill(statusColor)
                .frame(width: 14, height: 14)
            
            Text(status)
                .font(.alexandria12)
                .foregroundColor(.darkGray)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(.white)
        .clipShape(Capsule())
        .overlay(Capsule().stroke(statusColor))
    }
}
