import SwiftUI
import SwiftUIRouter

struct WelcomeScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    var authenticationManager = AuthenticationManager.shared
    
    var body: some View {
        VStack(alignment: .center) {
            Spacer()
            
            VStack(alignment: .center, spacing: 24) {
                Image("icon_gift_fill")
                    .resizable()
                    .frame(width: 96, height: 96)
                    .foregroundColorBasedOnTheme()
                
                VStack(spacing: 16) {
                    (
                        Text("أهلًا بك!")
                            .foregroundColor(.darkGray)
                        +
                        Text(" \(authenticationManager.user?.name ?? "") ")
                            .foregroundColor(colorBasedOnTheme())
                        +
                        Text("في بساتيين الخبرة")
                            .foregroundColor(.darkGray)
                    )
                    .font(.alexandria20)
                    .multilineTextAlignment(.center)
                    
                    (
                        Text("انضمامك محل تقدير! استمتع")
                            .foregroundColor(.darkGray)
                        +
                        Text(" بجلسة استشارية ")
                            .foregroundColor(colorBasedOnTheme())
                        +
                        Text("مجانية مع البستاني متاحة لك خلال شهر")
                            .foregroundColor(.darkGray)
                    )
                    .font(.alexandria14)
                    .multilineTextAlignment(.center)
                }
            }
            
            Spacer()
            
            Group {
                NavLink(to: "/home", replace: true) {
                    CustomButtonLabel(text: "بستن معنا")
                }
            }
            .padding(16)
            .background(Color.whity)
        }
    }
}

#Preview {
    WelcomeScreen()
}
