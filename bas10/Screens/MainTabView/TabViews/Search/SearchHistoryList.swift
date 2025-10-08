import SwiftUI
import Pigeon

struct SearchHistoryList: View {
    @StateObject var consultants: Query<Void, DefaultResponse<[Consultant]>> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "search_history_consultants"),
        endpoint: { SearchHistoryEndpoints.list }
    )
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("نتائج سابقة")
                .font(.alexandria16)
                .foregroundColor(.darkGray)
            
            if !(consultants.state.value?.data ?? []).isEmpty {
                Group {
                    ConsultantVerticalList(
                        items: consultants.state.value?.data ?? [],
                        loadMoreItems: {}
                    )
                }
            }
        }
        .padding(.horizontal, 16)
        .onAppear {
            consultants.refetch(request: ())
        }
    }
}

#Preview {
    SearchHistoryList()
}
