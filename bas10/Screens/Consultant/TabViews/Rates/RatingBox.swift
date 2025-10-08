import SwiftUI

struct RatingBox: View {
    var rating: Rating
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                Text(rating.user.name)
                    .font(.alexandria16)
                    .foregroundColor(.mainPurple)
                
                Text(rating.created_at_formatted)
                    .font(.alexandria12)
                    .foregroundColor(.mainGray)
            }
            
            VStack(spacing: 8) {                
                if let communication = rating.communication {
                    RatingItem(text: "جودة الأسلوب والتعامل", count: .constant(communication))
                }
                
                if let quality = rating.quality {
                    RatingItem(text: "الجودة التقنية للجلسة", count: .constant(quality))
                }
                
                if let experience = rating.experience {
                    RatingItem(text: "الخبرة بموضوع الجلسة", count: .constant(experience))
                }
            }
            
            Text(rating.comment)
                .font(.alexandria14)
                .foregroundColor(.darkGray)
                .multilineTextAlignment(.leading)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.whity)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}
