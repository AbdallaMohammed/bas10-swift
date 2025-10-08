import Foundation
import PusherSwift

class AuthRequestBuilder: AuthRequestBuilderProtocol {
    func requestFor(socketID: String, channelName: String) -> URLRequest? {
        var request = URLRequest(url: URL(string: "\(AppConfig.baseUrl)/standalone/broadcasting/auth")!)
        request.httpMethod = "POST"
        request.httpBody = "socket_id=\(socketID)&channel_name=\(channelName)".data(using: String.Encoding.utf8)
        request.addValue("Bearer \(KeyChainStorage.shared.getAuthToken() ?? "")", forHTTPHeaderField: "Authorization")
        return request
    }
}

// TODO: only use one channel subscription

class PusherHelper {
    static var shared: PusherHelper?

    private var pusher: Pusher!
    private var subscribedChannels: [String: [String]] = [:]

    init(apiKey: String, cluster: String) {
        let options = PusherClientOptions(
            authMethod: AuthMethod.authRequestBuilder(authRequestBuilder: AuthRequestBuilder()),
            host: .cluster(cluster)
        )

        pusher = Pusher(key: apiKey, options: options)
        pusher.connect()
    }

    static func initialize(apiKey: String, cluster: String) {
        shared = PusherHelper(apiKey: apiKey, cluster: cluster)
    }

    func subscribe<T: Codable>(to channelName: String, event: String, modelType: T.Type, eventHandler: @escaping (T?) -> Void) {
        if !hasAlreadySubscribed(channelName, event) {
            let channel = pusher.subscribe(channelName)
            channel.bind(eventName: event, eventCallback: { (event: PusherEvent) in
                self.handleEvent(event, modelType: modelType, eventHandler: eventHandler)
            })
            markAsSubscribed(channelName, event)
        }
    }

    func subscribe(
        to channelName: String,
        onMemberAdded: ((PusherPresenceChannelMember) -> Void)? = nil,
        onMemberRemoved: ((PusherPresenceChannelMember) -> Void)? = nil,
        onSubscriptionCountChanged: ((Int) -> Void)? = nil
    ) -> PusherPresenceChannel {
        return pusher.subscribeToPresenceChannel(
            channelName: channelName,
            onMemberAdded: onMemberAdded,
            onMemberRemoved: onMemberRemoved,
            onSubscriptionCountChanged: onSubscriptionCountChanged
        )
    }

    func subscribe(to channelName: String, event: String, eventHandler: @escaping () -> Void) {
        if !hasAlreadySubscribed(channelName, event) {
            let channel = pusher.subscribe(channelName)
            channel.bind(eventName: event, eventCallback: { (event: PusherEvent) in
                eventHandler()
            })
            markAsSubscribed(channelName, event)
        }
    }

    func unsubscribe(from channelName: String) {
        if subscribedChannels[channelName] != nil {
            pusher.unsubscribe(channelName)
            subscribedChannels.removeValue(forKey: channelName)
        }
    }

    func unsubscribePresence(from channelName: String) {
        pusher.unsubscribe(channelName)
    }

    func disconnect() {
        pusher.disconnect()
    }

    private func handleEvent<T: Codable>(_ event: PusherEvent, modelType: T.Type, eventHandler: @escaping (T?) -> Void) {
        guard let data = event.data?.data(using: .utf8) else {
            eventHandler(nil)
            return
        }

        let decoder = JSONDecoder()
        do {
            let decodedData = try decoder.decode(modelType, from: data)
            eventHandler(decodedData)
        } catch {
            print("Failed to decode event data: \(error)")
            eventHandler(nil)
        }
    }

    private func hasAlreadySubscribed(_ channelName: String, _ event: String) -> Bool {
        return subscribedChannels[channelName] != nil && ((subscribedChannels[channelName]?.contains(where: {e in e == event})) == true)
    }

    private func markAsSubscribed(_ channelName: String, _ event: String) {
        if var events = subscribedChannels[channelName] {
            events.append(event)
        } else {
            subscribedChannels[channelName] = [event]
        }
    }
    
    public func setDelegate(_ delegate: PusherDelegate) {
        self.pusher.connection.delegate = delegate
    }
}
