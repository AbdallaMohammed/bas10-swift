import SwiftUI

struct ConsultantGridCard: View {
    var consultant: Consultant
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            VStack(spacing: 0) {
                ConsultantAvatarView(consultant: consultant)
            
                VStack(alignment: .leading, spacing: 12) {
                    HStack(alignment: .top, spacing: 0) {
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text(consultant.name)
                                    .font(.alexandria14)
                                    .foregroundColor(.darkGray)
                                    .lineLimit(1)
                                
                                HStack(spacing: 2) {
                                    Image("icon_check_badge")
                                        .resizable()
                                        .frame(width: 16, height: 16)
                                        .foregroundColor(.mainPurple)
                                    
                                    if consultant.hasVanguardMedal() {
                                        Image("medal_of_excellence")
                                            .resizable()
                                            .frame(width: 16, height: 16)
                                    }
                                }
                            }
                            
                            Text(consultant.firstNSpecialities(3).map { $0.text }.joined(separator: " - "))
                                .font(.alexandria10)
                                .foregroundColor(.mainGray)
                                .lineLimit(1)
                        }
                        
                        Spacer()
                        
                        ConsultantFavoriteButtonView(
                            consultantId: consultant.id,
                            isFavorited: consultant.is_favorited,
                            favoritersCount: consultant.favoriters_count
                        )
                    }
                    
                    HStack(spacing: 8) {
                        HorizontalIconWithText(
                            iconName: "icon_flower_fill",
                            text: "\(String(format: "%.1f", consultant.rating.avg))/5"
                        )
                        
                        HorizontalIconWithText(
                            iconName: "icon_tree_fill",
                            text: String(consultant.projects.completed),
                            iconColor: .mainGreen
                        )
                        
                        if !consultant.authorize.free_session {
                            HorizontalIconWithText(
                                iconName: "icon_coin_vertical_fill",
                                text: "\(consultant.session_cost)",
                                iconColor: .fromHexString("#403657"),
                                textColor: .fromHexString("#403657"),
                                hasCurrencySymbol: true
                            )
                        } else {
                            ConsultantFreeSessionLabel(price: consultant.session_cost)
                        }
                    }
                }
                .padding(.vertical, 6)
                .padding(.horizontal, 8)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedCorner(radius: 14, corners: [.bottomLeft, .bottomRight])
                        .fill(Color.fromHexString("#FAF5F9"))
                )
            }
            .frame(maxWidth: .infinity)
            
            ConsultantCardTimeIndicator(
                isOnline: consultant.is_online,
                wasOnline: consultant.was_online
            )
        }
    }
}
