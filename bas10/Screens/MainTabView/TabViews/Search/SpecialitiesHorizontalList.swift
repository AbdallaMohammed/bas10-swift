import SwiftUI

struct SpecialitiesHorizontalList: View {
    var items: [Speciality]
    
    @Binding var selectedSpecialities: [Int]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(items) { speciality in
                    RoundedTextViewWithIcon(
                        icon: speciality.media,
                        text: speciality.text,
                        isSelected: Binding(
                            get: { selectedSpecialities.contains(speciality.id) },
                            set: { isSelected in
                                 if isSelected {
                                     selectedSpecialities.append(speciality.id)
                                 } else {
                                     if let index = selectedSpecialities.firstIndex(of: speciality.id) {
                                         selectedSpecialities.remove(at: index)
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
