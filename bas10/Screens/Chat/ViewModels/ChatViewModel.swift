import Foundation

@MainActor
class ChatViewModel : ObservableObject {
    @Published var items: [Message] = []
    @Published var room: Room? = nil
    
    @Published var isLoading: Bool = false
    @Published var isSending: Bool = false
    @Published var count: Int = 0
    
    @Published var isFetchingMore = false
    
    var pusherHelper = PusherHelper.shared
    
    private var page = 1
    private var canLoadMore = true
    
    public func fetchMessages(userId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await MessageService.list(userId: userId)
            
            items = res.data
            room = res.room
            
            count += items.count
        } catch {
            print(error)
        }
    }
    
    func loadMoreMessages(userId: Int) async {
        guard canLoadMore, !isFetchingMore else { return }
        
        isFetchingMore = true
        
        do {
            let res = try await MessageService.list(userId: userId, page: page + 1)
            
            DispatchQueue.main.async {
                if res.data.isEmpty {
                    self.canLoadMore = false
                } else {
                    self.items.append(contentsOf: res.data)
                    self.page += 1
                }
                self.isFetchingMore = false
            }
        } catch {
            print(error)
        }
    }
    
    public func sendMessage(userId: Int, roomId: Int, body: String, attachments: [String]) async {
        isSending = true
        defer { isSending = false }
        
        do {
            try await MessageService.send(userId: userId, roomId: roomId, body: body, attachments: attachments)
        } catch {
            print(error)
        }
    }
    
    public func listenToMessage(roomId: Int) {
        if let pusher = pusherHelper {
            pusher.subscribe(to: "presence-chat.\(roomId)", event: "messages.sent", modelType: Message.self) { data in
                if let message = data {
                    self.items.insert(message, at: 0)
                    self.count += 1
                }
            }
        }
    }
    
    public func unsubscribeFromRoomChannel() {
        if let pusher = pusherHelper {
            pusher.unsubscribe(from: "presence-chat.\(room?.id ?? 0)")
        }
    }
}
