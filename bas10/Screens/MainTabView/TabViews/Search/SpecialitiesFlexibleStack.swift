import SwiftUI

struct SpecialitiesFlexibleStack: View {
    var items: [Speciality]

    @Binding var selectedSpecialities: [Int]

    var body: some View {
        FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
            ForEach(items) { speciality in
                HorizontalSpecialityCard(
                    speciality: speciality,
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
                    ),
                    spacing: 8,
                    iconSize: 24,
                    iconColor: .mainGray
                )
            }
        }
    }
}
