import Foundation
import AgoraRtcKit

enum CallingStatus {
    case idle
    case joining
    case joined
}

class AgoraManager: NSObject, ObservableObject, AgoraRtcEngineDelegate {
    public let appId: String = "9b6aee1707094f0ab78f2ef7a4c0097b"
    
    public var role: AgoraClientRole = .broadcaster {
        didSet {
            updateClientRole()
        }
    }
    
    @Published public var joinedCall: Bool = false
    @Published public var localUserId: UInt = 0
    
    @Published public var callingStatus: CallingStatus = .idle
    
    public internal(set) var agoraEngine: AgoraRtcEngineKit!
    
    @Published public var remoteUsers: Set<UInt> = []
    
    @Published public var enabledVideos: Set<UInt> = []
    
    @Published public var callSettings: CallSettings
    
    public internal(set) var onLocalQuit: (() -> Void)?
    
    public init(
        role: AgoraClientRole = .audience,
        callSettings: CallSettings,
        uid: UInt,
        onLocalQuit: (() -> Void)? = nil
    ) {
        self.role = role
        self.callSettings = callSettings
        self.onLocalQuit = onLocalQuit
        super.init()
        self.localUserId = uid
        self.initializeAgoraEngine()
    }
    
    open func engineSetup() -> AgoraRtcEngineKit {
        let eng = AgoraRtcEngineKit.sharedEngine(withAppId: appId, delegate: self)
        eng.enableVideo()
        eng.setClientRole(role)
        return eng
    }
    
    open func updateClientRole() {
        agoraEngine.setClientRole(role)
    }
    
    @discardableResult
    open func joinChannel(
        channel: String,
        token: String? = nil,
        info: String? = nil
    ) -> Int32 {
        self.joinedCall = true
        self.callingStatus = .joining
        return self.agoraEngine.joinChannel(
            byToken: token,
            channelId: channel,
            info: info,
            uid: self.localUserId
        )
    }
    
    @discardableResult
    open func leaveChannel(
        leaveChannelBlock: ((AgoraChannelStats) -> Void)? = nil,
        destroyEngine: Bool = true
    ) -> Int32 {
        let leaveErr = self.agoraEngine.leaveChannel(leaveChannelBlock)
        self.agoraEngine.stopPreview()
        defer { if destroyEngine { AgoraRtcEngineKit.destroy() } }
        self.remoteUsers.removeAll()
        self.callingStatus = .idle
        return leaveErr
    }
    
    func toggleMicrophoneEnabled() {
        agoraEngine.enableLocalAudio(!callSettings.audioOn)
        
        callSettings = .init(
            audioOn: !callSettings.audioOn,
            videoOn: callSettings.videoOn,
            speakerOn: callSettings.speakerOn
        )
    }
    
    func toggleCameraEnabled() {
        agoraEngine.enableLocalVideo(!callSettings.videoOn)
        
        if callSettings.videoOn {
            agoraEngine.stopPreview()
            enabledVideos.remove(self.localUserId)
        } else {
            agoraEngine.startPreview()
            enabledVideos.insert(self.localUserId)
        }
        
        callSettings = .init(
            audioOn: callSettings.audioOn,
            videoOn: !callSettings.videoOn,
            speakerOn: callSettings.speakerOn
        )
    }
    
    func toggleSpeakerEnabled(uid: UInt, enabled: Bool) {
        agoraEngine.muteRemoteAudioStream(uid, mute: !enabled)
    }
    
    func toggleSpeakerphone() {
        agoraEngine.setEnableSpeakerphone(!callSettings.speakerOn)
        
        callSettings = .init(
            audioOn: callSettings.audioOn,
            videoOn: callSettings.videoOn,
            speakerOn: !callSettings.speakerOn
        )
    }
    
    func switchCamera() {
        agoraEngine.switchCamera()
    }
    
    private func initializeAgoraEngine() {
        agoraEngine = engineSetup()
    }
    
    func rtcEngine(_ engine: AgoraRtcEngineKit, didOccurError errorCode: AgoraErrorCode) {
        print("AgoraManager Error Occured: \(errorCode)")
    }
    
    func rtcEngine(
        _ engine: AgoraRtcEngineKit,
        didJoinChannel channel: String,
        withUid uid: UInt,
        elapsed: Int
    ) {
        print("AgoraManager, \(uid) joined channel \(channel)")
        if (uid != self.localUserId) {
            self.remoteUsers.insert(uid)
        } else {
            self.callingStatus = .joined
            self.publishCallSettings()
        }
    }
    
    open func rtcEngine(
        _ engine: AgoraRtcEngineKit,
        didJoinedOfUid uid: UInt,
        elapsed: Int
    ) {
        print("AgoraManager, remote \(uid) joined")
        self.remoteUsers.insert(uid)
    }
    
    func rtcEngine(
        _ engine: AgoraRtcEngineKit,
        remoteVideoStateChangedOfUid uid: UInt,
        state: AgoraVideoRemoteState,
        reason: AgoraVideoRemoteReason,
        elapsed: Int
    ) {
        switch state {
        case .decoding, .starting:
            enabledVideos.insert(uid)
        default:
            enabledVideos.remove(uid)
        }
    }
    
    func rtcEngine(
        _ engine: AgoraRtcEngineKit,
        didOfflineOfUid uid: UInt,
        reason: AgoraUserOfflineReason
    ) {
        if reason == .dropped || reason == .quit {
            if uid != localUserId {
                remoteUsers.remove(uid)
            }
        }
    }
    
    private func publishCallSettings() {
        agoraEngine.enableLocalAudio(callSettings.audioOn)
        agoraEngine.enableLocalVideo(callSettings.videoOn)
        agoraEngine.setEnableSpeakerphone(callSettings.speakerOn)
        
        if !callSettings.videoOn {
            agoraEngine.stopPreview()
        } else {
            agoraEngine.startPreview()
            enabledVideos.insert(self.localUserId)
        }
    }
}
