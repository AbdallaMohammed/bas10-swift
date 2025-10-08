import SwiftUI

struct ProjectDetailsCategories: View {
    let categories: [Category]
    @Binding var selectedCategories: [Int]

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("اختر تخصص بذرتك")
                .font(.alexandria14)
                .foregroundColor(.darkGray)

            FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                ForEach(categories) { category in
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
    }
}
