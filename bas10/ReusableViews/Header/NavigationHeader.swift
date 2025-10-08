import SwiftUI
import SwiftUIRouter

struct NavigationHeader<Content: View, BodyContent: View>: View {
    @EnvironmentObject var navigator: Navigator
    
    var text: String? = nil
    var items: () -> Content
    var showItems: Bool = false
    var itemsCenter: Bool = false
    var itemsSpacer: Bool = true
    var backButtonEnabled: Bool = true
    var onDismiss: () -> Void = {}
    var defaultDismiss: Bool = true
    var bgColor: Color? = nil
    var content: () -> BodyContent
    
    var body: some View {
        VStack(spacing: 24) {
            HStack(spacing: 0) {
                if backButtonEnabled {
                    Button(action: {
                        if defaultDismiss {
                            navigator.goBack()
                        }
                        onDismiss()
                    }, label: {
                        Image("icon_caret_right")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.mainGray)
                    })
                }
                
                if text != nil {
                    Spacer()
                    Text(text ?? "")
                        .font(.alexandria16)
                        .frame(maxWidth: .infinity, alignment: .center)
                }
                
                if showItems {
                    if itemsSpacer {
                        Spacer()
                    }
                    
                    items()
                    
                    if itemsCenter {
                        Spacer()
                    }
                }
            }
            
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(bgColor ?? colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
    }
}
