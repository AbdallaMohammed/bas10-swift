import SwiftUI

struct ConsultantFollowButtonView: View {
    var consultantId: Int
    @State var isFollowed: Bool = false
    var iconSize: CGFloat = 24

    var followViewModel = FollowViewModel()
    
    var body: some View {
        Button(action: toggleFollow, label: {
            Image(isFollowed ? "icon_bell_ringing_fill" : "icon_bell_ringing")
                .resizable()
                .frame(width: iconSize, height: iconSize)
                .foregroundColor(.mainPurple)
        })
    }
    
    private func toggleFollow() {
        Task {
            isFollowed.toggle()
            try await followViewModel.toggleFollow(consultantId: consultantId)
        }
    }
}

#Preview {
    ConsultantFollowButtonView(consultantId: 8)
}
