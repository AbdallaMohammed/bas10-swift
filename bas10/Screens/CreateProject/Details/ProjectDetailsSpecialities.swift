import SwiftUI

struct ProjectDetailsSpecialities: View {
    let specialities: [Speciality]
    @Binding var selectedSpeciality: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("اختر مجال بذرتك")
                .font(.alexandria14)
                .foregroundColor(.darkGray)

            FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                ForEach(specialities) { speciality in
                    HorizontalSpecialityCard(
                        speciality: speciality,
                        isSelected: Binding(
                            get: { return selectedSpeciality == speciality.id },
                            set: { _ in selectedSpeciality = speciality.id }
                        ),
                        spacing: 8,
                        iconSize: 24,
                        iconColor: .mainGray,
                        paddingHorizontal: 16
                    )
                }
            }
        }
    }
}
