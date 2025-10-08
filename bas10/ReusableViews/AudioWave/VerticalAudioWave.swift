import SwiftUI

struct VerticalAudioWave: View {
    @Binding var level: CGFloat
    @Binding var isRecording: Bool
    private let numberOfBars = 20
    
    var activeColor: Color = .mainPurple
    var disabledColor: Color = .mainGray

    var body: some View {
        GeometryReader { geometry in
            let height = geometry.size.height
            let width = geometry.size.width
            
            let barWidth = width / CGFloat(numberOfBars)
            let spacing = barWidth * 0.2

            HStack(spacing: spacing) {
                ForEach(0..<numberOfBars, id: \.self) { _ in
                    let baseHeight = height * 0.05
                    let dynamicHeight = isRecording
                        ? CGFloat.random(in: (level * height * 4)...(level * height * 6))
                        : baseHeight

                    RoundedRectangle(cornerRadius: barWidth / 2)
                        .fill(isRecording ? activeColor : disabledColor)
                        .frame(width: barWidth * 0.8, height: min(dynamicHeight, height))
                        .animation(
                            isRecording
                                ? Animation.easeOut(duration: 0.2).repeatForever(autoreverses: true)
                                : .default,
                            value: level
                        )
                        .frame(maxHeight: .infinity, alignment: .center)
                }
            }
            .frame(width: width, height: height, alignment: .center)
        }
        .drawingGroup()
    }
}
