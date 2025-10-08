import SwiftUI

struct ChatMessageCard: View {
    let authenticationManager: AuthenticationManager
    let message: Message
    
    private var senderId: Int {
        message.sender.id
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let attachments = message.attachments, !attachments.isEmpty {
                ChatMediaCard(attachments: attachments)
            }
            
            if let audio = message.audio, !audio.isEmpty {
                ChatAudioCard(
                    authenticationManager: authenticationManager,
                    audio: audio,
                    createdAt: message.created_at_formatted,
                    senderId: senderId
                )
            } else {
                ChatTextCard(
                    authenticationManager: authenticationManager,
                    message: message.body,
                    createdAt: message.created_at_formatted,
                    senderId: senderId
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: senderId == authenticationManager.user?.id ? .leading : .trailing)
    }
}

