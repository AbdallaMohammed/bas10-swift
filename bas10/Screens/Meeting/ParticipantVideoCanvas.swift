import SwiftUI
import AgoraRtcKit

extension AgoraRtcVideoCanvas: @retroactive ObservableObject {}

extension AgoraRtcVideoCanvas: @unchecked @retroactive Sendable {}

public protocol CanvasViewHelper: AnyObject {
    /// 📞 Instance of the Agora RTC Engine
    var agoraEngine: AgoraRtcEngineKit! { get }
    /// 🆔 Id of the local user in the channel.
    var localUserId: UInt { get }
}

extension AgoraManager: CanvasViewHelper {}

struct ParticipantVideoCanvas : UIViewRepresentable {
    @StateObject private var canvas = AgoraRtcVideoCanvas()
    
    @ObservedObject public var manager: AgoraManager
    
    public enum CanvasIdType {
        /// 🆔 Represents a user ID for the video stream. You'll use this for joining most channels.
        case userId(UInt)
        /// 🆔 Represents a user ID with an `AgoraRtcConnection` for the video stream.
        /// Used when you've joined a channel with `joinChannelEx`.
        case userIdEx(UInt, AgoraRtcConnection)
        /// 🆔 Represents a media source with an `AgoraVideoSourceType` and an optional media player ID.
        case mediaSource(AgoraVideoSourceType, mediaPlayerId: Int32?)
    }
    
    public internal(set) var canvasId: CanvasIdType
    
    public struct CanvasProperties {
        public var renderMode: AgoraVideoRenderMode
        
        public var cropArea: CGRect
        
        public var setupMode: AgoraVideoViewSetupMode
        
        public var mirrorMode: AgoraVideoMirrorMode
        
        public var enableAlphaMask: Bool
        
        public init(
            renderMode: AgoraVideoRenderMode = .hidden,
            cropArea: CGRect = .zero,
            setupMode: AgoraVideoViewSetupMode = .replace,
            mirrorMode: AgoraVideoMirrorMode = .disabled,
            enableAlphaMask: Bool = false
        ) {
            self.renderMode = renderMode
            self.cropArea = cropArea
            self.setupMode = setupMode
            self.mirrorMode = mirrorMode
            self.enableAlphaMask = enableAlphaMask
        }
    }
    
    private var canvasProperties: CanvasProperties
    
    public var renderMode: AgoraVideoRenderMode {
        get { canvasProperties.renderMode } set { canvasProperties.renderMode = newValue }
    }
    
    public var cropArea: CGRect {
        get { canvasProperties.cropArea } set { canvasProperties.cropArea = newValue }
    }
    
    public var setupMode: AgoraVideoViewSetupMode {
        get { canvasProperties.setupMode } set { canvasProperties.setupMode = newValue }
    }
    
    public var enableAlphaMask: Bool {
        get { canvasProperties.enableAlphaMask } set { canvasProperties.enableAlphaMask = newValue }
    }
    
    public var mirrorMode: AgoraVideoMirrorMode {
        get { canvasProperties.mirrorMode } set { canvasProperties.mirrorMode = newValue }
    }
    
    public init(
        manager: AgoraManager,
        uid: UInt,
        renderMode: AgoraVideoRenderMode = .hidden,
        cropArea: CGRect = .zero,
        setupMode: AgoraVideoViewSetupMode = .replace,
        mirrorMode: AgoraVideoMirrorMode = .disabled
    ) {
        self.init(
            manager: manager,
            canvasId: .userId(uid),
            canvasProps: CanvasProperties(
                renderMode: renderMode,
                cropArea: cropArea,
                setupMode: setupMode,
                mirrorMode: mirrorMode
            )
        )
    }
    
    public init(
        manager: AgoraManager,
        canvasId: CanvasIdType,
        canvasProps: CanvasProperties = CanvasProperties()
    ) {
        self.manager = manager
        self.canvasId = canvasId
        self.canvasProperties = canvasProps
    }
    
    func setUserId(to canvasId: CanvasIdType, agoraEngine: AgoraRtcEngineKit) {
        switch canvasId {
        case .userId(let userId):
            canvas.uid = userId
            if userId == manager.localUserId {
                agoraEngine.setupLocalVideo(canvas)
            } else {
                agoraEngine.setupRemoteVideo(canvas)
            }
        case .userIdEx(let userId, let connection):
            canvas.uid = userId
            agoraEngine.setupRemoteVideoEx(canvas, connection: connection)
        case .mediaSource(let sourceType, let playerId):
            canvas.sourceType = sourceType
            if let playerId { canvas.mediaPlayerId = playerId }
            agoraEngine.setupLocalVideo(canvas)
        }
    }
    
    public func makeUIView(context: Context) -> UIView {
        // Create and return the remote video view
        let canvasView = UIView()
        canvas.view = canvasView
        canvas.renderMode = canvasProperties.renderMode
        canvas.cropArea = canvasProperties.cropArea
        canvas.setupMode = canvasProperties.setupMode
        canvas.mirrorMode = canvasProperties.mirrorMode
        canvas.enableAlphaMask = canvasProperties.enableAlphaMask
        canvasView.isHidden = false
        
        self.setUserId(to: self.canvasId, agoraEngine: manager.agoraEngine)
        
        return canvasView
    }
    
    public func updateUIView(_ uiView: UIView, context: Context) {
        updateCanvasValues()
    }
    
    private func updateCanvasValues() {
        // Update the canvas properties if needed
        if canvas.renderMode != renderMode { canvas.renderMode = renderMode }
        if canvas.cropArea != cropArea { canvas.cropArea = cropArea }
        if canvas.setupMode != setupMode { canvas.setupMode = setupMode }
        if canvas.mirrorMode != mirrorMode { canvas.mirrorMode = mirrorMode }
        if canvas.enableAlphaMask != enableAlphaMask { canvas.enableAlphaMask = enableAlphaMask }
        
        self.setUserId(to: self.canvasId, agoraEngine: manager.agoraEngine)
    }
}
