import SwiftUI
import SwiftUIRouter
import Pigeon

struct MessagesScreen: View {
    @StateObject var rooms: Query<Void, DefaultResponse<[Room]>> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "user_rooms"),
        endpoint: { MessageEndpoints.listRooms }
    )

    @StateObject var deleteRoom: Mutation<String, SuccessResponse> = PigeonNetworkManager.shared.createMutation(
        endpoint: MessageEndpoints.delete
    )

    var body: some View {
        ScrollView(showsIndicators: false) {
            Header().padding(.top, 4)

            switch rooms.state {
            case .idle, .loading:
                ProgressView()
                    .padding(.top, 16)
            case .succeed(let response):
                LoopOrEmptyView(
                    items: response.data,
                    loopView: { room, _ in
                        NavLink(to: "/chat/"+String(room.user_id)) {
                            SwipeToDeleteRow(itemView: {
                                RoomCardView(room: room)
                            }, onDelete: { onDelete(room.id) })
                        }
                    },
                    emptyView: {
                        CenterInScrollView {
                            VStack(spacing: 16) {
                                Image("icon_chat_circle_dots")
                                    .resizable()
                                    .frame(width: 80, height: 80)
                                    .foregroundColorBasedOnTheme()

                                VStack(spacing: 8) {
                                    Text("ليس لديك رسائل حتي الآن")
                                        .font(.alexandria16)
                                        .foregroundColor(.darkGray)

                                    Text("تصفح البستانيين وتواصل معهم، وسيظهرون هنا.")
                                        .font(.alexandria14)
                                        .foregroundColor(.darkGray)
                                }
                            }
                        }
                    }
                )
                .padding([.top, .horizontal], 16)
            case .failed:
                CenterInScrollView {
                    Text("تعذر جلب مراسلاتك ... :(")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
            }
        }
        .onAppear {
            rooms.refetch(request: ())
        }
    }

    private func onDelete(_ roomId: Int) {
        deleteRoom.execute(with: String(roomId)) { _, invalidate in
            invalidate(QueryKey(value: "user_rooms"), .lastData)
        }
    }
}

#Preview {
    MessagesScreen()
}
