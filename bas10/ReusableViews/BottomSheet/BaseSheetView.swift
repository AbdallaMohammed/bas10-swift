import SwiftUI

struct BaseSheetView<Items: View, Content: View>: View {
    let title: String
    let content: () -> Content
    let items: () -> Items

    init(
        title: String,
        @ViewBuilder items: @escaping () -> Items = { EmptyView() },
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.title = title
        self.content = content
        self.items = items
    }
    
    var body: some View {
        VStack(spacing: 20) {
            HStack {
                Text(title)
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
                    .frame(maxWidth: .infinity, alignment: .center)
                
                items()
            }
            .padding(.top, 16)
            .padding(.bottom, 8)
            .padding(.horizontal, 16)
            
            content()
        }
    }
}

#Preview {
    BaseSheetView(
        title: "Sheet Title",
        content: {
            Text("Sheet Content Goes Here")
                .font(.body)
        }
    )
}
