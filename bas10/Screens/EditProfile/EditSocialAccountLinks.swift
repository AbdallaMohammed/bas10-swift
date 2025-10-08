import SwiftUI

struct EditSocialAccountLinks: View {
    @Binding var twitterAccount: String
    @Binding var linkedinAccount: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("الحسابات")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
        
            SocialAccountTextField(
                icon: "icon_x_logo",
                placeholder: "https://x.com",
                text: $twitterAccount
            )
            
            SocialAccountTextField(
                icon: "icon_linkedin_logo",
                placeholder: "https://linkedin.com",
                text: $linkedinAccount
            )
        }
    }
}

struct SocialAccountTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        HStack(spacing: 16) {
            Image(icon)
                .resizable()
                .frame(width: 22, height: 22)
                .foregroundColor(.darkGray)
            
            DefaultTextField(
                placeholder: placeholder,
                text: $text
            )
        }
    }
}
