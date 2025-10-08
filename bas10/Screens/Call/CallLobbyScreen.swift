import SwiftUI

struct CallLobbyScreen: View {
    @StateObject var viewModel: LobbyViewModel

    var user: User
    var project: Project

    var callId: String
    var callType: String
    @Binding var callSettings: CallSettings
    var onJoinCallTap: () -> ()
    var onCloseLobby: () -> ()

    init(
        user: User,
        project: Project,
        callId: String,
        callType: String,
        callSettings: Binding<CallSettings>,
        onJoinCallTap: @escaping () -> (),
        onCloseLobby: @escaping () -> ()
    ) {
        self.user = user
        self.project = project

        self.callId = callId
        self.callType = callType
        self.onJoinCallTap = onJoinCallTap
        self.onCloseLobby = onCloseLobby

        _callSettings = callSettings
        _viewModel = StateObject(
            wrappedValue: LobbyViewModel(
                callType: callType,
                projectId: project.id,
                callId: callId
            )
        )
    }

    var body: some View {
        GeometryReader { reader in
            VStack {
                ParticipantsInCallView(
                    consultant: project.getConsultant(user.id),
                    projectName: project.name,
                    participantsCount: $viewModel.participantsCount
                )

                Spacer()

                VStack(spacing: 16) {
                    CameraCheckView(
                        viewModel: viewModel,
                        callSettings: callSettings,
                        availableSize: reader.size
                    )

                    CallSettingsView(
                        callSettings: $callSettings,
                        participantsCount: $viewModel.participantsCount,
                        onJoinCallTap: onJoinCallTap
                    )
                }
            }
        }
        .padding(.horizontal, 16)
        .onAppear {
            viewModel.startCamera(front: true)
            viewModel.subscribeForCallJoinUpdates()
            
            Task {
                await viewModel.notifyParticipants()
            }
        }
        .onDisappear {
            viewModel.stopCamera()
            viewModel.unsubscribePusherChannel()
        }
    }
}
