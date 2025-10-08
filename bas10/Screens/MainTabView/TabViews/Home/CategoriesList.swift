import SwiftUI

struct CategoriesList: View {
    var items: [Category] = []
    @Binding var selectedCategories: [Int]
    
    var body: some View {
        HorizontalScrollViewWithReader(items: items, spacing: 8) { category in
            RoundedTextView(
                text: category.text,
                isSelected: Binding(
                    get: { selectedCategories.contains(category.id) },
                    set: { isSelected in
                         if isSelected {
                             selectedCategories.append(category.id)
                         } else {
                             if let index = selectedCategories.firstIndex(of: category.id) {
                                 selectedCategories.remove(at: index)
                             }
                         }
                     }
                )
            )
        }
    }
}
