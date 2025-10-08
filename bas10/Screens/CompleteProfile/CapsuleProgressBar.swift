import SwiftUI

struct CapsuleProgressBar: View {
    var totalSteps: Int
    var currentStep: Int
    
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<totalSteps, id: \.self) { index in
                Capsule()
                    .fill(index + 1 <= currentStep ? Color.mainGreen : Color.fromHexString("#C4C7C4"))
                    .frame(width: 40, height: 6)
            }
        }
        .frame(maxWidth: .infinity, alignment: .center)
    }
}

#Preview {
    CapsuleProgressBar(totalSteps: 8, currentStep: 1)
}
