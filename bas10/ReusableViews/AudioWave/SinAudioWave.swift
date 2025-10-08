import SwiftUI

struct SinAudioWave: View {
    @Binding var level: CGFloat
    
    var body: some View {
        GeometryReader { geometry in
            let width = geometry.size.width
            let height = geometry.size.height
            
            ZStack {
                ForEach(0..<5) { index in
                    let offset = CGFloat(index) * 10
                    
                    Path { path in
                        let midHeight = height / 2
                        path.move(to: CGPoint(x: 0, y: midHeight))
                        
                        for x in stride(from: 0, to: width, by: 1) {
                            let relativeX = x / width
                            let normalizeWave = sin(relativeX * .pi * 2 + offset)
                            let y = midHeight + normalizeWave * self.level * 50
                            
                            path.addLine(to: CGPoint(x: x, y: y))
                        }
                    }
                    .stroke(lineWidth: 2)
                    .foregroundColor(.blue.opacity(Double(1 - index) * 0.2))
                }
            }
        }
    }
}

#Preview {
    SinAudioWave(level: .constant(1))
}
