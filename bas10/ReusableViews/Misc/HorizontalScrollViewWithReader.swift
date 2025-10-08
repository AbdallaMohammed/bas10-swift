import SwiftUI

struct HorizontalScrollViewWithReader<Content: View, Item: Identifiable>: View {
    var items: [Item]
    var spacing: CGFloat = 20
    var showsIndicators: Bool = false
    
    var prepend: AnyView? = nil
    var append: AnyView? = nil
    
    @ViewBuilder var content: (Item) -> Content
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: showsIndicators) {
            HStack(spacing: spacing) {
                if let prepend = prepend {
                    prepend
                }
                
                ForEach(items) { item in
                    content(item)
                }
                
                if let append = append {
                    append
                }
            }
            .padding(.vertical, 4)
        }
    }
    
    func prepend<PrependContent: View>(_ view: PrependContent) -> Self {
        var copy = self
        copy.prepend = AnyView(view)
        return copy
    }
    
    func append<AppendContent: View>(_ view: AppendContent) -> Self {
        var copy = self
        copy.append = AnyView(view)
        return copy
    }
}
