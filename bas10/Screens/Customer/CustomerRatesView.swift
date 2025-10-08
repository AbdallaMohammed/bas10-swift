import SwiftUI

struct CustomerRatesView: View {
    let customerId: Int
    let customerName: String
    let rating: CustomerRating?
    
    @ObservedObject var ratingViewModel = RatingViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("التقييمات")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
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
                    Text("لا توجد تقييمات متاحة ل\(customerName) حالياًً.")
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
                await ratingViewModel.fetchRatings(consultantId: customerId)
            }
        }
    }
}
