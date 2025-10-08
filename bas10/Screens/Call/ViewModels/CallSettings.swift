import Foundation
import Combine

public enum CameraPosition: Sendable, Equatable {
    case front
    case back

    public func next() -> CameraPosition {
        self == .front ? .back : .front
    }
}

public final class CallSettings: ObservableObject, Sendable, Equatable, CustomStringConvertible {
    /// Whether the audio is on for the current user.
    public let audioOn: Bool
    /// Whether the video is on for the current user.
    public let videoOn: Bool
    /// Whether the speaker is on for the current user.
    public let speakerOn: Bool
    /// Whether the audio output is on for the current user.
    public let audioOutputOn: Bool
    /// The camera position for the current user.
    public let cameraPosition: CameraPosition

    public init(
        audioOn: Bool = true,
        videoOn: Bool = true,
        speakerOn: Bool = true,
        audioOutputOn: Bool = true,
        cameraPosition: CameraPosition = .front
    ) {
        self.audioOn = audioOn
        self.speakerOn = speakerOn
        self.audioOutputOn = audioOutputOn
        self.cameraPosition = cameraPosition
        self.videoOn = videoOn
    }

    public static func == (lhs: CallSettings, rhs: CallSettings) -> Bool {
        lhs.audioOn == rhs.audioOn &&
            lhs.videoOn == rhs.videoOn &&
            lhs.speakerOn == rhs.speakerOn &&
            lhs.audioOutputOn == rhs.audioOutputOn &&
            lhs.cameraPosition == rhs.cameraPosition
    }

    public var shouldPublish: Bool {
        audioOn || videoOn
    }

    public var description: String {
        """
        CallSettings
        - audioOn: \(audioOn)
        - videoOn: \(videoOn)
        - speakerOn: \(speakerOn)
        - audioOutputOn: \(audioOutputOn)
        - cameraPosition: \(cameraPosition == .front ? "front" : "back")
        """
    }
}

