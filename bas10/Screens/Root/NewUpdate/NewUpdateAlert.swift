import SwiftUI

struct NewUpdateAlert: View {
    var body: some View {
        HStack(spacing: 12) {
            Image("icon_warning_circle_fill")
                .resizable()
                .frame(width: 30, height: 30)
                .foregroundColor(.white)
            
            VStack(alignment: .leading, spacing: 8) {
                Text("نسخة محسّنة متوفرة!")
                    .font(.alexandria16)
                    .foregroundColor(.white)
                
                Text("حدّث وبستن واستمتع بتجربة أفضل")
                    .font(.alexandria12)
                    .foregroundColor(.white)
            }
            
            Spacer()
            
            CustomButton(
                text: "حدّث الآن!",
                action: openAppStorePage,
                bgColor: .white,
                strokeColor: .white,
                textColor: colorBasedOnTheme()
            )
        }
        .ignoresSafeArea()
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .padding(.horizontal, 16)
        .backgroundBasedOnTheme()
    }
    
    private func openAppStorePage() {
        if let url = URL(string: "itms-apps://itunes.apple.com/app/id6636548497"), UIApplication.shared.canOpenURL(url) {
             UIApplication.shared.open(url)
         }
    }
}

#Preview {
    NewUpdateAlert()
}
