import SwiftUI

struct ProjectInvitationDateView: View {
    var invitation: ProjectInvitation
    
    var isDefaultDesign: Bool = true
    
    var color: Color {
        isDefaultDesign ? Color.fromHexString("#938F94") : .white
    }
    
    var textColor: Color {
        isDefaultDesign ? .darkGray : .white
    }
    
    var body: some View {
        VStack(spacing: 12) {
            Text(invitation.date_month)
                .font(.alexandria14)
                .foregroundColor(textColor)
            
            Text(invitation.date_day)
                .font(.alexandria14)
                .foregroundColor(textColor)
        }
        .padding(.vertical, 7)
        .padding(.horizontal, 12)
        .cornerRadius(12)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(color, lineWidth: 1)
        )
    }
}
