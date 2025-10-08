import SwiftUI
import AVFoundation

class AudioRecorder: ObservableObject {
    private var audioRecorder: AVAudioRecorder!
    private var timer: Timer?
    private var startTime: Date?
    
    @Published var audioLevel: CGFloat = 0.0
    @Published var recordingTime: String = "00:00"
    
    @Published var hasRecording: Bool = false
    
    func startRecording() {
        let audioSession = AVAudioSession.sharedInstance()
        
        do {
            try audioSession.setCategory(.playAndRecord, mode: .default, options: .defaultToSpeaker)
            try audioSession.setActive(true)
            
            let url = getAudioFileUrl()
            let settings: [String: Any] = [
                AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                AVSampleRateKey: 12000,
                AVNumberOfChannelsKey: 1,
                AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
            ]
            
            audioRecorder = try AVAudioRecorder(url: url, settings: settings)
            audioRecorder.isMeteringEnabled = true
            audioRecorder.record()
            
            startTime = Date()
            hasRecording = false
            startMonitoring()
        } catch {
            print("Failed to set up audio recorder: \(error)")
        }
    }
    
    func stopRecording() {
        audioRecorder.stop()
        timer?.invalidate()
        timer = nil
        startTime = nil
        audioLevel = 0.0
        
        let fileManager = FileManager.default
        hasRecording = fileManager.fileExists(atPath: getAudioFileUrl().path)
    }
    
    func getAudioFileUrl() -> URL {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        return paths[0].appendingPathComponent("recording.m4a")
    }
    
    private func startMonitoring() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) { _ in
            self.audioRecorder.updateMeters()
            
            let normalizedPower = pow(10, self.audioRecorder.averagePower(forChannel: 0) / 20)
            DispatchQueue.main.async {
                self.audioLevel = CGFloat(normalizedPower)
            }
            
            if let startTime = self.startTime {
                let elapsed = Date().timeIntervalSince(startTime)
                let minutes = Int(elapsed) / 60
                let seconds = Int(elapsed) % 60
                DispatchQueue.main.async {
                    self.recordingTime = String(format: "%02d:%02d", minutes, seconds)
                }
            }
        }
    }
}

