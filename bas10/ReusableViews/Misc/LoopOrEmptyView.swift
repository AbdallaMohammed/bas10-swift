import SwiftUI

struct LoopOrEmptyView<Item: Identifiable, LopperView: View, EmptyView: View>: View {
    let items: [Item]
    let loopView: (Item, Int) -> LopperView
    let emptyView: () -> EmptyView
    
    var body: some View {
        Group {
            if items.isEmpty {
                emptyView()
            } else {
                ForEach(items) { item in
                    if let index = items.firstIndex(where: { $0.id == item.id }) {
                        loopView(item, index)
                    }
                }
            }
        }
    }
}
