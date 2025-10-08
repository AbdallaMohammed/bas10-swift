import SwiftUI

struct BasicInformation: View {
    var avatar: String?
    var name: String
    var venguardMedal: Bool = false
    var specialities: [Speciality]? = nil
    var categories: [Category]? = nil

    let isOnline: Bool
    let wasOnline: Bool

    let audioOn: Bool
    let videoOn: Bool

    var body: some View {
        HStack(alignment: .center, spacing: 16) {
            ZStack(alignment: .bottom) {
                AvatarView(
                    url: avatar,
                    placeholder: Image("icon_avatar"),
                    size: 104,
                    bgColor: .clear
                )

                ConsultantCardMeetingPreferences(
                    audioOn: audioOn,
                    videoOn: videoOn
                )
                .offset(y: -8)
            }

            VStack(alignment: .leading, spacing: 12) {
                HStack {
                    Text(name)
                        .font(.alexandria22)
                        .foregroundColor(Color.darkGray)
                        .lineLimit(1)

                    Image("icon_check_badge")
                        .resizable()
                        .frame(width: 20, height: 20)
                        .foregroundColor(.mainPurple)

                    if venguardMedal {
                        Image("medal_of_excellence")
                            .resizable()
                            .frame(width: 16, height: 16)
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    if specialities != nil {
                        Text(specialities?.map{ $0.text }.joined(separator: " - ") ?? "")
                            .font(.alexandria12)
                            .foregroundColor(.mainPurple)
                    }

                    if categories != nil {
                        Text(categories?.map{ $0.text }.joined(separator: " - ") ?? "")
                            .font(.alexandria12)
                            .foregroundColor(.mainGray)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
