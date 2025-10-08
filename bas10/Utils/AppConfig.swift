import Foundation

enum AppConfig {
    private static let config: [String: Any] = {
        guard let dict = Bundle.main.infoDictionary else {
            fatalError("Info.plist Not Found")
        }
        return dict
    }()
    
    static let baseUrl: URL = {
        guard let urlString = config[Constants.BASE_URL] as? String else {
            fatalError("BASE_URL Not Found")
        }
        
        guard let url = URL(string: urlString) else {
            fatalError("Invalid BASE_URL")
        }
        
        return url
    }()
    
    static let apiVersion: String = {
        guard let apiVersion = config[Constants.API_VERSION] as? String else {
            fatalError("API_VERSION Not Found")
        }
        
        return apiVersion
    }()
    
    static let agoraAppId: String = {
        guard let appId = config[Constants.AGORA_APP_ID] as? String else {
            fatalError("AGORA_APP_ID Not Found")
        }
        
        return appId
    }()
}
