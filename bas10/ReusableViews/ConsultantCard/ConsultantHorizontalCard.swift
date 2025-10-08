import SwiftUI
import SwiftUIRouter

struct ConsultantHorizontalCard: View {
    @EnvironmentObject private var navigator: Navigator
    
    let consultant: Consultant
    var selectedDate: Date = Date.now

    @ObservedObject var authenticationManager = AuthenticationManager.shared

    @State private var isDatesSheetPresented: Bool = false

    var body: some View {
        VStack(spacing: 8) {
            HStack(alignment: .top, spacing: 8) {
                NavLink(to: "/consultants/"+String(consultant.id)) {
                    ZStack(alignment: .topLeading) {
                        ZStack(alignment: .bottomTrailing) {
                            CustomAsyncImage(
                                url: consultant.avatar,
                                defaultIcon: Image(systemName: "user"),
                                customImage: { image in
                                    image
                                        .resizable()
                                        .frame(width: 102, height: 106)
                                        .cornerRadius(12)
                                }
                            )

                            ConsultantCardMeetingPreferences(
                                audioOn: consultant.meeting_preferences.audio,
                                videoOn: consultant.meeting_preferences.video
                            ).offset(x: -8, y: -8)
                        }

                        ConsultantCardTimeIndicator(
                            isOnline: consultant.is_online,
                            wasOnline: consultant.was_online,
                            size: 10
                        )
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 4) {
                            HStack {
                                Text(consultant.name)
                                    .font(Font.alexandria16)
                                    .foregroundColor(Color.darkGray)
                                    .lineLimit(1)

                                Image("icon_check_badge")
                                    .resizable()
                                    .frame(width: 16, height: 16)
                                    .foregroundColor(Color.mainPurple)

                                if consultant.hasVanguardMedal() {
                                    Image("medal_of_excellence")
                                        .resizable()
                                        .frame(width: 16, height: 16)
                                }
                            }

                            Text(consultant.bio ?? "-")
                                .font(Font.alexandria10)
                                .foregroundColor(Color.darkGray)
                                .lineLimit(2)
                                .multilineTextAlignment(.leading)
                        }

                        Spacer()

                        VStack(spacing: 16) {
                            ConsultantFavoriteButtonView(
                                consultantId: consultant.id,
                                isFavorited: consultant.is_favorited,
                                favoritersCount: consultant.favoriters_count,
                                spacing: 4,
                                iconSize: 24
                            )

                            ConsultantFollowButtonView(
                                consultantId: consultant.id,
                                isFollowed: consultant.is_followed,
                                iconSize: 24
                            )
                        }
                    }

                    FlexStack(verticalSpacing: 8, horizontalSpacing: 8) {
                        ForEach(consultant.schedules) { schedule in
                            Button(action: { isDatesSheetPresented = true }, label: {
                                Text("\(schedule.to_time) - \(schedule.from_time)")
                                    .font(.alexandria10)
                                    .foregroundColor(.white)
                                    .padding(.vertical, 6)
                                    .padding(.horizontal, 8)
                                    .background(schedule.getSelectedScheduleColor())
                                    .clipShape(Capsule())
                            })
                        }
                    }
                }
            }

            Grid(horizontalSpacing: 8, verticalSpacing: 8) {
                GridRow {
                    HStack {
                        VerticalIconWithText(
                            iconName: "icon_flower_fill",
                            text: "\(String(format: "%.1f", consultant.rating.avg))/5",
                            iconWidth: 24,
                            iconHeight: 24,
                            textFont: .alexandria10
                        )

                        Spacer()

                        VerticalIconWithText(
                            iconName: "icon_tree_fill",
                            text: String(consultant.projects.completed),
                            iconColor: .mainGreen,
                            iconWidth: 24,
                            iconHeight: 24,
                            textFont: .alexandria10
                        )

                        Spacer()
                        
                        if !consultant.authorize.free_session {
                            VerticalIconWithText(
                                iconName: "icon_coin_vertical_fill",
                                text: "\(consultant.session_cost)",
                                iconColor: .fromHexString("#403657"),
                                iconWidth: 24,
                                iconHeight: 24,
                                textFont: .alexandria10,
                                textColor: .fromHexString("#403657"),
                                hasCurrencySymbol: true
                            )
                        } else {
                            ConsultantFreeSessionLabel(
                                price: consultant.session_cost,
                                iconHeight: 24,
                                iconWidth: 24,
                                fontSize: .alexandria8,
                                priceFontSize: .alexandria10,
                                symbolSize: 10,
                                spacing: 8,
                                horizontal: false
                            )
                        }
                    }
                    .frame(maxWidth: .infinity)

                    ConsultantCardHorizontalCardActions(
                        consultant: consultant,
                        authenticationManager: authenticationManager,
                        isDatesSheetPresented: $isDatesSheetPresented,
                        disabled: authenticationManager.user?.id == consultant.id
                    )
                    .frame(maxWidth: .infinity)
                }
            }
        }
        .padding([.horizontal, .bottom], 8)
        .padding(.top, 12)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            RoundedCorner(radius: 16, corners: .allCorners)
                .fill(Color.fromHexString("#FAF5F9"))
        )
    }
}
