import Foundation
import SwiftUI

@MainActor
class ExtensionViewModel: ObservableObject {
    private var authenticationManager = AuthenticationManager.shared
    
    @Published private(set) var isLoading: Bool = false
    @Published private(set) var isFinished: Bool = false
    
    @Published private(set) var remainingMinutes: Int
    @Published private(set) var remainingSeconds: Int = 1
    
    @Published private(set) var showExtensionRequestAlert: Bool = false
    @Published private(set) var showExtensionIncomingRequest: Bool = false
    @Published private(set) var showExtensionRequestAcceptedAlert: Bool = false
    @Published private(set) var showExtensionRequestRejectedAlert: Bool = false
    
    @Published private var timer: DispatchSourceTimer? = nil
    @Published private var backgroundEntryDate: Date? = nil
    
    private var projectId: Int
    private var callId: String
    private var userId: Int
    
    private var isProjectOwner: Bool {
        userId == authenticationManager.user?.id
    }
    
    private let pusherHelper = PusherHelper.shared
    
    init(
        duration: Int = 10,
        projectId: Int,
        callId: String,
        userId: Int
    ) {
        self.remainingMinutes = duration
        
        self.callId = callId
        
        self.projectId = projectId
        self.userId = userId
    }
    
    public func listenToEvents() {
        self.listenToExtensionRequestEvent()
        self.listenToAcceptEvent()
        self.listenToRejectEvent()
    }
    
    public func leavePusherChannel() {
        pusherHelper?.unsubscribe(from: "presence-getstream.\(callId)")
    }
    
    private func listenToExtensionRequestEvent() {
        pusherHelper?.subscribe(
            to: "presence-getstream.\(callId)",
            event: ".extensionRequest.created",
            modelType: IncomingExtensionRequest.self,
            eventHandler: { data in
                print("Received a request")
                self.showExtensionIncomingRequest = data?.isPending() ?? false && !self.isProjectOwner
            }
        )
    }
    
    private func listenToAcceptEvent() {
        pusherHelper?.subscribe(
            to: "presence-getstream.\(callId)",
            event: ".extensionRequest.accepted",
            modelType: IncomingExtensionRequest.self,
            eventHandler: { data in
                print("Accepted a request")
                self.showExtensionRequestAcceptedAlert = data?.isAccepted() ?? true && self.isProjectOwner
                self.remainingMinutes += data?.duration ?? 10
            }
        )
    }
    
    private func listenToRejectEvent() {
        pusherHelper?.subscribe(
            to: "presence-getstream.\(callId)",
            event: ".extensionRequest.rejected",
            modelType: IncomingExtensionRequest.self,
            eventHandler: { data in
                print("Rejected a request")
                self.showExtensionRequestRejectedAlert = data?.isRejected() ?? true && self.isProjectOwner
            }
        )
    }
    
    public func start() {
        startCountdownTimer()
    }
    
    private func startCountdownTimer() {
        stopCountdownTimer()
        
        timer = DispatchSource.makeTimerSource(queue: DispatchQueue.main)
        
        timer?.schedule(deadline: .now(), repeating: 1)
        timer?.setEventHandler {
            self.shouldShowExtensionAlert()
            
            if self.remainingMinutes > 0 && self.remainingSeconds == 0 {
                self.remainingMinutes -= 1
                self.remainingSeconds = 59
            } else if self.remainingSeconds > 0 {
                self.remainingSeconds -= 1
            } else {
                self.stopCountdownTimer()
                
                self.onFinish()
            }
        }
        timer?.resume()
    }
    
    public func stop() {
        stopCountdownTimer()
    }
    
    private func stopCountdownTimer() {
        timer?.cancel()
        timer = nil
    }
    
    private func adjustForBackgroundTime() {
        guard let backgroundEntryDate else { return }
        
        let elapsedTime = Date().timeIntervalSince(backgroundEntryDate)
        let elapsedSeconds = Int(elapsedTime)
        
        let totalRemainingSeconds = (remainingMinutes * 60) + remainingSeconds - elapsedSeconds
        if totalRemainingSeconds > 0 {
            remainingMinutes = totalRemainingSeconds / 60
            remainingSeconds = totalRemainingSeconds % 60
        } else {
            remainingMinutes = 0
            remainingSeconds = 0
            
            onFinish()
        }
    }
    
    private func onFinish() {
        isFinished = true
    }
    
    private func shouldShowExtensionAlert() {
        self.showExtensionRequestAlert = (self.remainingMinutes == 3 && self.remainingSeconds == 59) || self.showExtensionRequestAlert
    }
    
    public func canShowCustomerExtensionAlert() -> Bool {
        return showExtensionRequestAlert && isProjectOwner
    }
    
    public func dismissExtenionRequestAlert() {
        self.showExtensionRequestAlert = false
    }
    
    public func dismissExtensionRequestIncomingAlert() {
        self.showExtensionIncomingRequest = false
    }
    
    public func dismissExtensionRequestAcceptedAlert() {
        self.showExtensionRequestAcceptedAlert = false
    }
    
    public func dismissExtensionRequestRejectedAlert() {
        self.showExtensionRequestRejectedAlert = false
    }
    
    public func sendExtensionRequest() async {
        isLoading = true
        defer {
            isLoading = false
            dismissExtenionRequestAlert()
        }
        
        do {
            try await ExtensionRequestService.send(projectId: projectId)
        } catch {
            print(error)
        }
    }
    
    public func acceptExtensionRequest() async {
        isLoading = true
        defer {
            isLoading = false
            dismissExtensionRequestIncomingAlert()
        }
        
        do {
            try await ExtensionRequestService.accept(projectId: projectId)
        } catch {
            print(error)
        }
    }
    
    public func rejectExtensionRequest() async {
        isLoading = true
        defer {
            isLoading = false
            dismissExtensionRequestIncomingAlert()
        }
        
        do {
            try await ExtensionRequestService.reject(projectId: projectId)
        } catch {
            print(error)
        }
    }
}
