import SwiftUI

struct RatingSummary: View {
    var rating: ConsultantRating?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack(spacing: 8) {
                HStack(spacing: 4) {
                    Image("icon_flower_fill")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(.mainPurple)
                    
                    Text("5/\(String(rating?.avg ?? 0))")
                        .font(.alexandria20)
                }
                
                Text("\(String(rating?.count ?? 0)) أشجار")
                    .font(.alexandria12)
                    .foregroundColor(.mainGray)
            }
            
            VStack(spacing: 8) {
                RatingItem(text: "جودة الأسلوب والتعامل", count: .constant(rating?.communication ?? 0))
                RatingItem(text: "الجودة التقنية للجلسة", count: .constant(rating?.quality ?? 0))
                RatingItem(text: "الخبرة بموضوع الجلسة", count: .constant(rating?.experience ?? 0))
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(Color.lightPurple)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}
