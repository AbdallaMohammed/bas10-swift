import SwiftUI

struct ParticipantsInCallView: View {
    let consultant: ProjectUser
    let projectName: String

    @Binding var participantsCount: Int

    var body: some View {
        VStack(spacing: 40) {
            VStack(spacing: 8) {
                Text("استعد لبدأ جلستك القادمة مع")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)

                Text(consultant.name)
                    .font(.alexandria20)
                    .foregroundColorBasedOnTheme()

                Text("عن \(projectName)")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
            }

            ZStack {
                AvatarView(
                    url: consultant.avatar,
                    placeholder: Image("icon_avatar"),
                    size: 152,
                    bgColor: .clear
                )
            }
            .overlay(
                VStack {
                    Spacer()

                    if participantsCount == 0 {
                        ParticipantStatusView(
                            status: "لم يصل",
                            statusColor: .fromHexString("#e8e8e8")
                        )
                    } else {
                        ParticipantStatusView(
                            status: "متاح الآن",
                            statusColor: Color.mainPurple
                        )
                    }
                }
            )
        }
    }
}
