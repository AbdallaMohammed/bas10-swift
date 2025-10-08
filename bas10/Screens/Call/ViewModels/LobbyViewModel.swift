import AVFoundation
import PusherSwift
import Combine
import SwiftUI

@MainActor
public class LobbyViewModel: ObservableObject {
    private let camera: Any
    private var imagesTask: Task<Void, Never>?
    private var joinEventsTask: Task<Void, Never>?
    private var leaveEventsTask: Task<Void, Never>?
    
    @Published public var viewfinderImage: Image?
    @Published public var participantsCount: Int = 0
    
    private let pusherHelper = PusherHelper.shared
    
    let projectId: Int
    let call: String
    
    public init(callType: String, projectId: Int, callId: String) {
        self.projectId = projectId
        call = callId
        
        if #available(iOS 14, *) {
            camera = Camera()
            imagesTask = Task {
                await handleCameraPreviews()
            }
        } else {
            camera = NSObject()
        }
    }
    
    @available(iOS 14, *)
    func handleCameraPreviews() async {
        let imageStream = (camera as? Camera)?.previewStream.dropFirst()
            .map(\.image)
        
        guard let imageStream = imageStream else { return }

        for await image in imageStream {
            await MainActor.run {
                viewfinderImage = image
            }
        }
    }
    
    public func startCamera(front: Bool) {
        if #available(iOS 14, *) {
            if front {
                (camera as? Camera)?.switchCaptureDevice()
            }
            Task {
                await(camera as? Camera)?.start()
            }
        }
    }
    
    public func stopCamera() {
        imagesTask?.cancel()
        imagesTask = nil
        if #available(iOS 14, *) {
            (camera as? Camera)?.stop()
        }
    }
    
    public func subscribeForCallJoinUpdates() {
        if let pusherHelper {
            let channel = pusherHelper.subscribe(
                to: "presence-getstream.\(call)",
                onMemberAdded: { _ in
                    self.participantsCount = 1
                },
                onMemberRemoved: { _ in
                    self.participantsCount = 0
                }
            )
            
            channel.bind(eventName: "pusher:subscription_succeeded") { data in
                DispatchQueue.main.async {
                    self.participantsCount = channel.members.count - 1
                }
            }
        }
    }
    
    public func unsubscribePusherChannel() {
        if let pusherHelper {
            pusherHelper.unsubscribePresence(from: "presence-getstream.\(call)")
            
            self.participantsCount = 0
        }
    }
    
    public func notifyParticipants() async {
        do {
            try await LobbyService.joined(projectId: projectId)
        } catch {
            print(error)
        }
    }
}

extension Image: @unchecked Sendable {}

private extension CIImage {
    var image: Image? {
        let ciContext = CIContext()
        guard let cgImage = ciContext.createCGImage(self, from: extent) else { return nil }
        return Image(decorative: cgImage, scale: 1, orientation: .up)
    }
}
