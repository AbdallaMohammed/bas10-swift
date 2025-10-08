import SwiftUI

struct CompleteProfileSpecialities: View {
    var items: [Speciality]
    @Binding var selectedSpecialities: [Int]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("مجال أو مجالات خبراتكم")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]) {
                ForEach(items) { item in
                    SpecialityCard(
                        speciality: item,
                        isSelected: Binding(
                            get: { selectedSpecialities.contains(item.id) },
                            set: { isSelected in
                                 if isSelected {
                                     selectedSpecialities.append(item.id)
                                 } else {
                                     if let index = selectedSpecialities.firstIndex(of: item.id) {
                                         selectedSpecialities.remove(at: index)
                                     }
                                 }
                             }
                        ),
                        iconSize: 56
                    )
                }
            }
        }
    }
}
