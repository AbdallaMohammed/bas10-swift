import SwiftUI

struct CompleteProfileCategories: View {
    var items: [Category]
    @Binding var selectedCategories: [Int]
    
    var spacing: CGFloat = 16
    
    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            Text("تخصصك")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                ForEach(items) { item in
                    RoundedTextView(
                        text: item.text,
                        isSelected: Binding(
                            get: { selectedCategories.contains(item.id) },
                            set: { isSelected in
                                 if isSelected {
                                     selectedCategories.append(item.id)
                                 } else {
                                     if let index = selectedCategories.firstIndex(of: item.id) {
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
