import SwiftUI

struct EditProfileSpecialities: View {
    let items: [Speciality]
    @Binding var selectedSpecialities: [Int]
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("مجالك")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
            
            SpecialitiesFlexibleStack(
                items: items,
                selectedSpecialities: $selectedSpecialities
            )
        }
    }
}
