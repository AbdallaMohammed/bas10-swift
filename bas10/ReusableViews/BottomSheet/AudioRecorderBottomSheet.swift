import SwiftUI
import AVFAudio

struct AudioRecorderBottomSheet: View {
    @Binding var isPresented: Bool
    
    @State private var isRecording = false
    @StateObject private var recorder = AudioRecorder()
    
    let onAttach: (_ url: URL) -> Void
    
    var body: some View {
        BaseSheetView(title: "رسالة صوتية") {
            VStack(spacing: 16) {
                VStack {
                    VStack(alignment: .center) {
                        Text(recorder.recordingTime)
                            .font(.alexandria16)
                            .foregroundColor(.darkGray)
                        
                        VerticalAudioWave(level: $recorder.audioLevel, isRecording: $isRecording)

                        HStack {
                            Button(action: {
                                isRecording.toggle()
                                if isRecording {
                                    recorder.startRecording()
                                } else {
                                    recorder.stopRecording()
                                }
                            }, label: {
                                if isRecording {
                                    Image("icon_square_fill")
                                        .resizable()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(.mainPurple)
                                } else {
                                    Image("icon_microphone_fill")
                                        .resizable()
                                        .frame(width: 40, height: 40)
                                        .foregroundColor(.mainPurple)
                                }
                            })
                        }
                    }
                    .padding(24)
                    .background(Color.lightPurple)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
                }
                .padding(.horizontal, 16)
                
                VStack {
                    CustomButton(
                        text: "إرفاق",
                        action: onSubmit,
                        disabled: !recorder.hasRecording
                    )
                }
                .padding(16)
            }
        }
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func onSubmit() {
        onAttach(recorder.getAudioFileUrl())
        onClose()
    }
}

#Preview {
    AudioRecorderBottomSheet(isPresented: .constant(true)) { _ in }
}
