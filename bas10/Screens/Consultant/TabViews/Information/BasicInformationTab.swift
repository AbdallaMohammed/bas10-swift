import SwiftUI

struct BasicInformationTab: View {
    let text: String
    var venguardMedal: Bool = false
    let certificates: [Certificate]
    let experiences: [Experience]
    let accounts: UserSocialAccounts?

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text(text)
                .font(.alexandria12)
                .foregroundStyle(Color.darkGray)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .background(Color.lightPurple)
                .clipShape(RoundedCorner(radius: 16, corners: .allCorners))

            if !certificates.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("الشهادات")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)

                    ForEach(certificates) { certificate in
                        ConsultantCertificate(certificate: certificate)
                    }
                }
            }

            if !experiences.isEmpty {
                VStack(alignment: .leading, spacing: 8) {
                    Text("الخبرات")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)

                    VStack(spacing: 16) {
                        ForEach(experiences) { experience in
                            ConsultantExperience(experience: experience)
                        }
                    }
                }
            }
            
            if venguardMedal {
                VStack(alignment: .leading, spacing: 8) {
                    Text("الأوسمة")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)

                    ConsultantVenguardMedal()
                }
            }
            
            if let accounts {
                HStack(spacing: 16) {
                    SocialAccountButton(icon: "icon_x_logo", url: accounts.twitter)
                    SocialAccountButton(icon: "icon_linkedin_logo", url: accounts.linkedin)
                }
            }
        }
    }
}

struct SocialAccountButton: View {
    let icon: String
    let url: String
    
    @Environment(\.openURL) var openURL
    
    var body: some View {
        if let url = URL(string: url) {
            RoundedButtonWithIcon(action: {
                openURL(url)
            }, content: {
                Image(icon)
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.mainPurple)
            })
        }
    }
}
