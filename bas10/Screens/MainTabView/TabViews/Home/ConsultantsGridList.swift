import SwiftUI
import SwiftUIRouter

struct ConsultantsGridList: View {
    let items: [Consultant]
    let loadMoreItems: () -> Void
    
    var body: some View {
        ScrollView {
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 2), spacing: 16) {
                ForEach(items.indices, id: \.self) { index in
                    NavLink(to: "/consultants/\(items[index].id)") {
                        ConsultantGridCard(consultant: items[index])
                            .onAppear {
                                if index == items.count - 1 && items.count > 0 {
                                    loadMoreItems()
                                }
                            }
                    }
                }
            }
        }
    }
}
