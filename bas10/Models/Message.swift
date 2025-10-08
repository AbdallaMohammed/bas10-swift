import Foundation

struct MessageSender: Identifiable, Codable {
    let id: Int
    let name: String
    let type: String
    let avatar: String
}

struct Message: Identifiable, Codable {
    let id: Int
    let body: String?
    let sender: MessageSender
    let attachments: [Media]?
    let audio: String?
    let created_at: String
    let created_at_formatted: String?
    
    func getMessageBody() -> String {
        if let body = self.body {
            return body
        }
        
        if let attachments = self.attachments, !attachments.isEmpty {
            return "مرفقات"
        }
        
        return "ملف صوتي"
    }
}
