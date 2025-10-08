import SwiftUI

struct RatesTab: View {
    var consultantId: Int
    var consultantName: String
    var rating: ConsultantRating?
    var completedProjectsCount: Int
    
    @StateObject private var ratingViewModel = RatingViewModel()
    
    var body: some View {
        VStack(spacing: 16) {
            RatingSummary(rating: rating)
            
            ForEach(ratingViewModel.items) { rating in
                RatingBox(rating: rating)
            }
        }
        .if(ratingViewModel.isLoading) { _ in
            ProgressView()
        }
        .if(Int(rating?.count ?? 0) <= 0) { _ in
            VStack(spacing: 16) {
                Image("icon_flower_fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.mainPurple)
                
                VStack(spacing: 8) {
                    Text("لا توجد تقييمات متاحة ل\(consultantName) حالياًً.")
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                    
                    Text("كن أول من يترك تقييماً")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
            }
        }
        .onAppear {
            Task {
                await ratingViewModel.fetchRatings(consultantId: consultantId)
            }
        }
    }
}
