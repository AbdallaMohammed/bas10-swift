import SwiftUI
import AVFoundation

struct ChatAudioCard: View {
    let authenticationManager: AuthenticationManager
    let audio: String
    let createdAt: String?
    let senderId: Int
    
    @State private var isPlaying: Bool = false
    @State private var player: AVPlayer?
    @State private var duration: Float64 = 0
    @State private var currentTime: Float64 = 0
    @State private var timeObserverToken: Any?
    
    @State private var playbackLevel: CGFloat = 0.2
    
    private var isUser: Bool {
        senderId == authenticationManager.user?.id
    }
    
    private var formattedDuration: String {
        let time = isPlaying ? max(0, (duration - currentTime) + 1) : duration
        let min = Int(time) / 60
        let sec = Int(time) % 60
        return String(format: "%01d:%02d", min, sec)
    }
    
    var body: some View {
        HStack(spacing: 8) {
            HStack(alignment: .center, spacing: 8) {
                Text(formattedDuration)
                    .font(.alexandria12)
                    .foregroundColor(isUser ? .white : .darkGray)
                
                VerticalAudioWave(
                    level: $playbackLevel,
                    isRecording: $isPlaying,
                    activeColor: isUser ? .white : .darkGray,
                    disabledColor: isUser ? .white : .darkGray
                )
                
                Button(action: togglePlayback, label: {
                    Image(isPlaying ? "icon_pause_fill" : "icon_play_fill")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(isUser ? .white : .darkGray)
                })
            }
            .foregroundColor(isUser ? .white : .darkGray)
            .padding(12)
            .background(isUser ? colorBasedOnTheme() : colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            
            Text(createdAt ?? "الآن")
                .font(.alexandria10)
                .foregroundColor(.darkGray)
        }
        .onAppear {
            setupAudio()
            fakeWaves()
        }
    }
    
    private func setupAudio() {
        guard let url = URL(string: audio) else { return }
        player = AVPlayer(url: url)

        Task {
            let asset = AVAsset(url: url)
            
            do {
                let durationCMTime = try await asset.load(.duration)
                let durationSeconds = CMTimeGetSeconds(durationCMTime)
                await MainActor.run {
                    duration = durationSeconds
                }
            } catch {
                print("Failed to load duration:", error)
            }
        }
    }
    
    private func togglePlayback() {
        guard let player = player else { return }

        if isPlaying {
            player.pause()
            isPlaying = false
            return
        }

        player.seek(to: .zero)
        player.play()

        isPlaying = true

        if timeObserverToken == nil {
            let interval = CMTime(seconds: 1, preferredTimescale: 200)
            timeObserverToken = player.addPeriodicTimeObserver(forInterval: interval, queue: .main) { time in
                currentTime = CMTimeGetSeconds(time)
            }
        }

        NotificationCenter.default.addObserver(
            forName: .AVPlayerItemDidPlayToEndTime,
            object: player.currentItem,
            queue: .main
        ) { _ in
            player.seek(to: .zero)
            player.pause()
            
            isPlaying = false
            currentTime = 0
            playbackLevel = 0.2

            if let token = timeObserverToken {
                player.removeTimeObserver(token)
                timeObserverToken = nil
            }
        }
    }
    
    private func fakeWaves() {
        Timer.scheduledTimer(withTimeInterval: 0.2, repeats: true) { _ in
            if isPlaying {
                playbackLevel = CGFloat.random(in: 0.1...0.4)
            }
        }
    }
}
