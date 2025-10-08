import SwiftUI

struct ConsultantVerticalList: View {
    let items: [Consultant]
    let loadMoreItems: () -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            ForEach(items.indices, id: \.self) { index in
                ConsultantHorizontalCard(consultant: items[index])
                    .onAppear {
                        if index == items.count - 1 {
                            loadMoreItems()
                        }
                    }
            }
        }
    }
}
