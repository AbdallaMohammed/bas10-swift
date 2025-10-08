import SwiftUI
import Pigeon
import SwiftUIRouter

struct NotificationsScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    // TODO: make it paginatedQuery instead
    @StateObject var notifications: Query<Int, DefaultResponse<[Notification]>> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "user_notifications"),
        endpoint: NotificationEndpoints.list
    )

    @StateObject var deleteNotification: Mutation<String, SuccessResponse> = PigeonNetworkManager.shared.createMutation(
        endpoint: NotificationEndpoints.delete
    )

    var body: some View {
        VStack(spacing: 8) {
            ScrollView(showsIndicators: false) {
                switch notifications.state {
                case .idle, .loading:
                    ProgressView()
                        .padding(.top, 16)
                case .succeed(let response):
                    LoopOrEmptyView(
                        items: response.data,
                        loopView: { notification, _ in
                            SwipeToDeleteRow(itemView: {
                                NotificationItemView(notification: notification)
                                    .onTapGesture {
                                        navigateToNotificationRoute(notification)
                                    }
                            }, onDelete: { onDelete(notification.id) })
                        },
                        emptyView: {
                            CenterInScrollView {
                                VStack(spacing: 16) {
                                    Image("icon_bell_v2")
                                        .resizable()
                                        .frame(width: 80, height: 80)
                                        .foregroundColorBasedOnTheme()

                                    Text("لا توجد إشعارات في الوقت الحالي")
                                        .font(.alexandria16)
                                        .foregroundColor(.darkGray)
                                }
                            }
                        }
                    )
                case .failed:
                    CenterInScrollView {
                        Text("تعذر جلب إشعاراتك ... :(")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .withNavigationHeader(text: "الإشعارات")
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .onAppear {
            notifications.refetch(request: 1)

            AuthenticationManager.shared.setUnreadNotificationsCount(0)
        }
    }

    private func onDelete(_ notificationId: String) {
        deleteNotification.execute(with: notificationId) { _, invalidate in
            invalidate(QueryKey(value: "user_notifications"), .lastData)
        }
    }
    
    private func navigateToNotificationRoute(_ notification: Notification) {
        guard let link = notification.getSimpleLink() else { return }
        navigator.navigate(link)
    }
}

#Preview {
    NotificationsScreen()
}
