import SwiftUI

struct BetaVersionBadge: View {
    var type: String
    
    var body: some View {
        Text("نسخة تجريبية")
            .font(.alexandria14)
            .foregroundColorBasedOnType(type)
            .padding(.vertical, 8)
            .padding(.horizontal, 12)
            .backgroundBasedOnType(type, colors: [.fromHexString("#F6EDFF"), .fromHexString("#ECFFFB")])
            .clipShape(Capsule())
    }
}
