import SwiftUI

struct ConsultantCardTimeIndicator: View {
    var isOnline: Bool = false
    var wasOnline: Bool = false

    var size: CGFloat = 12
    
    private var indicatorColor: Color {
        if !isOnline && !wasOnline {
            return .fromHexString("#808080")
        }
        if isOnline {
            return .mainGreen
        }
        return .yellow
    }
    
    var body: some View {
        ZStack {
            Circle()
                .fill(Color.white)
                .frame(width: size + 4, height: size + 4)
            
            Circle()
                .fill(indicatorColor)
                .frame(width: size, height: size)
        }
        .offset(x: -2, y: -2)
    }
}

#Preview {
    ConsultantCardTimeIndicator()
}
