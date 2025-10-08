import SwiftUI

struct MeetingContainerSetup: View {
    @ObservedObject private var projectViewModel: ProjectViewModel    
    
    private var callId: String
    private var callSettings: CallSettings
    
    @State private var userToken: String?

    @Environment(\.dismiss) var dismiss

    init(
        projectViewModel: ProjectViewModel,
        callId: String,
        callSettings: CallSettings
    ) {
        self.projectViewModel = projectViewModel

        self.callId = callId
        self.callSettings = callSettings
    }

    var body: some View {
        VStack {
            if let userToken, let project = projectViewModel.item {
                MeetingCallContainer(
                    project: project,
                    callId: callId,
                    userToken: userToken,
                    callSettings: callSettings
                )
            } else {
                ProgressView()
            }
        }
        .onAppear {
            Task {
                do {
                    let res = try await CallService.token(projectId: projectViewModel.item?.id ?? 0)
                    userToken = res.token
                } catch {
                    print(error)
                }
            }
        }
    }
}
