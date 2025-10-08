import SwiftUI

struct SpecialitiesList: View {
    var items: [Speciality] = []
    @Binding var selectedSpeciality: Int?
    
    var body: some View {
        HorizontalScrollViewWithReader(items: items) { speciality in
            SpecialityCard(
                speciality: speciality,
                isSelected: Binding(
                    get: { selectedSpeciality == speciality.id },
                    set: { isSelected in
                        if isSelected {
                            selectedSpeciality = speciality.id
                        } else {
                            selectedSpeciality = nil
                        }
                    }
                )
            )
        }
        .prepend(
            Button(action: {
                selectedSpeciality = nil
            }, label: {
                VStack(spacing: 4) {
                    Image("icon_squares_four_duotone")
                        .resizable()
                        .frame(width: 32, height: 32)
                        .foregroundColor(.mainGray)
                    
                    Text("الكل")
                        .font(.alexandria12)
                        .foregroundColor(.mainGray)
                }
            })
        )
    }
}
