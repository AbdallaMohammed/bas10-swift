import SwiftUI

struct ConsultantVenguardMedal: View {
    var body: some View {
        VStack(spacing: 12) {
            Image("medal_of_excellence")
                .resizable()
                .frame(width: 48, height: 48)
            
            Text("الطليعة")
                .font(.alexandria12)
                .foregroundColor(.darkGray)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color.lightGreen)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}

#Preview {
    ConsultantVenguardMedal()
}
