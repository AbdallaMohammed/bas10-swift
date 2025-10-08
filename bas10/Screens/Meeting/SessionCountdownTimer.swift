import SwiftUI

struct SessionCountdownTimer: View {
    @ObservedObject private var extensionViewModel: ExtensionViewModel
    
    var onFinish: (() -> Void)?
    
    init(
        extensionViewModel: ExtensionViewModel,
        onFinish: (() -> Void)? = nil
    ) {
        self.extensionViewModel = extensionViewModel
        self.onFinish = onFinish
    }
    
    private var timerBackgroundColor: Color {
        if extensionViewModel.remainingMinutes > 5 {
            return .mainGreen
        } else if extensionViewModel.remainingMinutes > 3 {
            return .yellow
        } else {
            return .mainRed
        }
    }
    
    var body: some View {
        VStack {
            Text(extensionViewModel.remainingMinutes > 0 ? "باقي \(extensionViewModel.remainingMinutes) دقائق" : "\(extensionViewModel.remainingSeconds) ثوان")
                .font(.alexandria10)
                .foregroundColor(.white)
                .padding(8)
                .background(timerBackgroundColor)
                .clipShape(Capsule())
        }
        .onAppear {
            extensionViewModel.start()
        }
        .onDisappear {
            extensionViewModel.stop()
        }
        .onChange(of: extensionViewModel.isFinished) { _ in
            if extensionViewModel.isFinished {
                onFinish?()
            }
        }
    }
}
