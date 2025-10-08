import SwiftUI
import AVFAudio
import Toasts

struct ChatRecordSendBox: View {
    @Environment(\.presentToast) var presentToast
    
    @Binding var audioUrl: URL?
    
    let isLoading: Bool
    let onSubmit: () -> Void
    let onChangeType: () -> Void
    
    private let maxRecordingDuration: TimeInterval = 600
    
    @State private var isRecording = false
    @StateObject private var recorder = AudioRecorder()
    
    @State private var recordingDuration: TimeInterval = 0
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    private var formattedDuration: String {
        let minutes = Int(recordingDuration) / 60
        let seconds = Int(recordingDuration) % 60
        return String(format: "%01d:%02d", minutes, seconds)
    }
    
    var body: some View {
        VStack {
            HStack(alignment: .center) {
                sendButton
                Spacer()
                recorderContainer
                Spacer()
                closeButton
            }
            .padding(12)
            .background(Color.fromHexString("#E6E1E6"))
            .clipShape(RoundedCorner(radius: 24, corners: .allCorners))
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .onAppear {
            startRecording()
        }
    }
    
    private var recorderContainer: some View {
        HStack(alignment: .center, spacing: 16) {
            Text(formattedDuration)
                .font(.alexandria12)
                .foregroundColor(.darkGray)
            
            VerticalAudioWave(level: $recorder.audioLevel, isRecording: $isRecording)
                .frame(height: 24)
        }
        .onReceive(timer) { _ in
            guard isRecording else { return }
            
            if recordingDuration < maxRecordingDuration {
                recordingDuration += 1
            } else {
                stopRecording()
                updateAudioUrl()
                showLimitToast()
            }
        }
    }
    
    private var sendButton: some View {
        Button(action: {
            stopRecording()
            updateAudioUrl()
            onSubmit()
        }, label: {
            Image("icon_paper_plane_right_fill")
                .resizable()
                .frame(width: 24, height: 24)
                .foregroundColor(.white)
        })
        .disabled(isLoading)
        .frame(width: 40, height: 40)
        .backgroundBasedOnTheme()
        .clipShape(Circle())
    }
    
    private var closeButton: some View {
        Button(action: {
            stopRecording()
            removeAudioUrl()
            onChangeType()
        }, label: {
            if isLoading {
                ProgressView()
                    .frame(width: 24, height: 24)
            } else {
                Image("icon_x")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
            }
        })
        .disabled(isLoading)
        .frame(width: 40, height: 40)
        .background(Color.fromHexString("#FAF5F9"))
        .clipShape(Circle())
    }
    
    private func startRecording() {
        isRecording = true
        recorder.startRecording()
    }
    
    private func stopRecording() {
        isRecording = false
        recorder.stopRecording()
    }
    
    private func updateAudioUrl() {
        self.audioUrl = recorder.getAudioFileUrl()
    }
    
    private func removeAudioUrl() {
        self.audioUrl = nil
    }
    
    private func showLimitToast() {
        presentToast(ToastValue(
            icon: Image(systemName: "circle.slash"),
            message: "لا يمكن إرسال رسالة صوتية تتخطى ال ٥ دقائق"
        ))
    }
}
