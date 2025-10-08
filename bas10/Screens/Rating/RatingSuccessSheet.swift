import SwiftUI

struct RatingSuccessSheet: View {
    @Binding var isPresented: Bool
    
    var body: some View {
        BaseSheetView(title: "") {
            VStack(spacing: 16) {
                Image("icon_plant_fill")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.mainGreen)
                
                VStack(spacing: 8) {
                    Text("أصبحت بذرتك ثمرة")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                    
                    Text("نتمنى لك مزيدًا من النماء، وننتظرك في الجلسة القادمة")
                        .font(.alexandria12)
                        .foregroundColor(.mainGray)
                }
            }
            .padding(.bottom, 40)
        }
    }
    
    private func onClose() {
        isPresented = false
    }
}

#Preview {
    RatingSuccessSheet(isPresented: .constant(true))
}
