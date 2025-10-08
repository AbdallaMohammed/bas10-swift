import SwiftUI

struct ConsultantExperience: View {
    var experience: Experience
    
    var body: some View {
        HStack {
            HStack(spacing: 8) {
                Text(experience.year ?? "")
                    .font(.alexandria20)
                    .foregroundColor(.mainGreen)
                
                Text(experience.job_title ?? "")
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
            }
            Spacer()
            Text(experience.issuer ?? "")
                .font(.alexandria10)
                .foregroundColor(.mainGray)
        }
        .padding(16)
        .background(Color.lightGreen)
        .clipShape(RoundedCorner(radius: 24))
    }
}
