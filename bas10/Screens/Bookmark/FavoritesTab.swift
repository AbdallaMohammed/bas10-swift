import SwiftUI
import Pigeon

struct FavoritesTab: View {
    @StateObject var consultants: PaginatedQuery<Void, OneNumericPaginatedQueryKey, [Consultant]> = PigeonNetworkManager.shared.createPaginatedQuery(
        key: QueryKey(value: "favorite_consultants"),
        endpoint: { _, page in FavoriteEndpoints.list(page: page) }
    )
    
    @State private var loadedConsultants: [Consultant] = []
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                if (loadedConsultants.isEmpty) {
                    CenterInScrollView {
                        emptyView
                    }
                } else {
                    ConsultantVerticalList(
                        items: loadedConsultants,
                        loadMoreItems: loadMoreConsultants
                    )
                }
            }
        }
        .onAppear {
            consultants.refetch(request: ())
        }
        .onReceive(consultants.state.value.publisher) { _ in
            updateLoadedConsultants()
        }
    }
    
    private var emptyView: some View {
        VStack(spacing: 16) {
            Image("icon_heart")
                .resizable()
                .frame(width: 80, height: 80)
                .foregroundColor(.mainPurple)
            
            VStack(alignment: .center, spacing: 8) {
                Text("ليس لديك بستانيين في المفضلة حالياً")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
                
                Text("لتفضيل أي بستاني أضغط على أيقونة القلب في بطاقته أو صفحته")
                    .font(.alexandria14)
                    .foregroundColor(.mainGray)
                    .multilineTextAlignment(.center)
            }
        }
        .frame(maxHeight: .infinity)
    }
    
    private func loadMoreConsultants() {
        consultants.fetchNextPage()
    }
    
    private func updateLoadedConsultants() {
        if let newData = consultants.state.value {
            loadedConsultants = newData
        }
    }
}

#Preview {
    FavoritesTab()
}
