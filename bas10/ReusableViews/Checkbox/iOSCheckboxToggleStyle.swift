import SwiftUI

struct iOSCheckboxToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }, label: {
            HStack(spacing: 8) {
                Image(configuration.isOn ? "icon_check_circle_fill" : "icon_circle")
                    .resizable()
                    .frame(width: 18, height: 18)
                    .foregroundColor(configuration.isOn ? colorBasedOnTheme() : .darkGray)
                
                configuration.label
            }
        })
    }
}
