import KeychainSwift

class KeyChainStorage {
    static let shared = KeyChainStorage()
    
    private let instance = KeychainSwift()
    
    enum Keys {
        static let AUTH_TOKEN = "bas10-auth-token"
        static let STREAM_VOICE_ID = "bas10-stream-voice-id"
        static let STREAM_PUSH_TOKEN = "bas10-stream-push-token"
        static let FCM_TOKEN = "bas10-fcm-token"
    }
    
    public func setAuthToken(_ value: String) -> Bool {
        return instance.set(value, forKey: Keys.AUTH_TOKEN)
    }
    
    public func getAuthToken() -> String? {
        return instance.get(Keys.AUTH_TOKEN)
    }
    
    public func deleteAuthToken() -> Void {
        instance.delete(Keys.AUTH_TOKEN)
    }
    
    public func savePushToken(_ value: String) {
        instance.set(value, forKey: Keys.STREAM_PUSH_TOKEN)
    }
    
    public func saveFCMToken(_ value: String) {
        instance.set(value, forKey: Keys.FCM_TOKEN)
    }
}
