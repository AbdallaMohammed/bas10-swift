import SwiftUI
import SwiftUIRouter

struct CallScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    let projectId: Int

    @StateObject private var authenticationManager = AuthenticationManager.shared
    @StateObject private var projectViewModel = ProjectViewModel()

    @State private var isJoined = false
    @State private var isFinished = false

    @State private var shouldNavigateToMeeting: Bool = false
    
    @State var callSettings: CallSettings

    @Environment(\.dismiss) var dismiss

    init(projectId: Int) {
        self.projectId = projectId

        _callSettings = .init(wrappedValue: CallSettings(
            audioOn: false,
            videoOn: false
        ))
    }

    var body: some View {
        VStack {
            if let project = projectViewModel.item, let user = authenticationManager.user {
                CallLobbyScreen(
                    user: user,
                    project: project,
                    callId: projectViewModel.getCallId(),
                    callType: projectViewModel.getCallType(),
                    callSettings: $callSettings,
                    onJoinCallTap: onJoinCallTap,
                    onCloseLobby: {}
                )
            } else {
                ProgressView()
            }
        }
        .padding(.top, 16)
        .withNavigationHeader(items: {
            Button(action: {
                if let user = authenticationManager.user {
                    navigator.navigate("/chat/"+String(projectViewModel.getConsultantId(user.id)))
                }
            }, label: {
                Image("icon_chat_circle_dots")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
            })
        }, showItems: true)
        .frame(maxWidth: .infinity)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .onAppear {
            Task {
                await projectViewModel.getProject(projectId: projectId)
            }
        }
        .fullScreenCover(isPresented: $isJoined, content: {
            MeetingContainerSetup(
                projectViewModel: projectViewModel,
                callId: projectViewModel.getCallId(),
                callSettings: callSettings
            )
            .onDisappear(perform: onFinish)
        })
    }

    private func onJoinCallTap() {
        isJoined = true
    }

    private func onFinish() {
        navigator.navigate("/project-rating/"+String(projectId), replace: true)
    }
}
