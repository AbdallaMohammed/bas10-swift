import SwiftUI

struct ChatScreen: View {
    let userId: Int
    var defaultDismiss: Bool = true
    
    var authenticationManager = AuthenticationManager.shared
    
    @StateObject private var chatViewModel = ChatViewModel()
    @StateObject private var documentViewModel = DocumentViewModel()
    
    @State private var isRecordAudio: Bool = false
    
    @State private var isLoading: Bool = false
    @State private var message: String = ""
    @State private var selectedImages: [UIImage] = []
    @State private var audioUrl: URL? = nil
    
    @Environment(\.dismiss) var dismiss
    
    init(userId: Int, defaultDismiss: Bool = true) {
        self.userId = userId
        self.defaultDismiss = defaultDismiss
    }
    
    var body: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                ScrollViewReader { scrollViewProxy in
                    VStack(alignment: .leading, spacing: 16) {
                        HStack { Spacer() }
                            .id("Top")
                        
                        if (chatViewModel.isFetchingMore) {
                            ProgressView()
                        }
                        
                        ForEach(chatViewModel.items.reversed(), id: \.id) { message in
                            ChatMessageCard(
                                authenticationManager: authenticationManager,
                                message: message
                            )
                        }
                        
                        HStack { Spacer() }
                            .id("Empty")
                    }
                    .padding(16)
                    .background(GeometryReader { geo -> Color in
                        DispatchQueue.main.async {
                            let minY = geo.frame(in: .global).minY
                            if minY > 100 && !chatViewModel.isFetchingMore {
                                Task {
                                    await chatViewModel.loadMoreMessages(userId: userId)
                                }
                            }
                        }
                        
                        return Color.clear
                    })
                    .onReceive(chatViewModel.$count) { _ in
                        withAnimation(.easeInOut(duration: 0.5)) {
                            scrollViewProxy.scrollTo("Empty", anchor: .bottom)
                        }
                    }
                }
            }
            .if(chatViewModel.items.isEmpty) { _ in
                emptyView
            }
            
            Spacer()
            
            if isRecordAudio {
                ChatRecordSendBox(
                    audioUrl: $audioUrl,
                    isLoading: isLoading,
                    onSubmit: onSubmit,
                    onChangeType: { isRecordAudio = false }
                )
            } else {
                ChatDefaultSendBox(
                    message: $message,
                    images: $selectedImages,
                    isLoading: isLoading,
                    onSubmit: onSubmit,
                    onChangeType: { isRecordAudio = true }
                )
            }
        }
        .if(chatViewModel.isLoading) { _ in
            VStack {
                ProgressView()
            }
            .frame(maxHeight: .infinity)
        }
        .withNavigationHeader(items: {
            HStack(spacing: 8) {
                if let room = chatViewModel.room {
                    AvatarView(
                        url: room.avatar,
                        placeholder: Image("icon_avatar"),
                        size: 48,
                        bgColor: .clear
                    )
                    
                    Text(room.name)
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                }
            }
            .padding(.leading, 20)
        }, showItems: true, itemsSpacer: false, onDismiss: onDismiss, defaultDismiss: defaultDismiss)
        .onAppear {
            Task {
                await chatViewModel.fetchMessages(userId: userId)
                
                if let roomId = chatViewModel.room?.id {
                    chatViewModel.listenToMessage(roomId: roomId)
                }
            }
        }
        .onDisappear {
            chatViewModel.unsubscribeFromRoomChannel()
        }
    }
    
    var emptyView: some View {
        VStack(spacing: 16) {
            if let room = chatViewModel.room {
                AvatarView(
                    url: room.avatar,
                    placeholder: Image("icon_avatar"),
                    size: 136,
                    bgColor: .clear
                )
                
                Text("إبدأ في التواصل مع \(room.name)")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
            }
        }
        .frame(maxHeight: .infinity)
    }

    private func onSubmit() {
        isLoading = true
        
        Task {
            await uploadImages()
            await uploadAudio()
            
            await chatViewModel.sendMessage(
                userId: authenticationManager.user?.id ?? 0,
                roomId: chatViewModel.room?.id ?? 0,
                body: message,
                attachments: documentViewModel.tokens
            )
            
            resetForm()
            isLoading = false
        }
    }
    
    private func uploadImages() async {
        if !selectedImages.isEmpty {
            for image in selectedImages {
                await documentViewModel.uploadFile(uiImage: image, collection: "attachments")
            }
        }
    }
    
    private func uploadAudio() async {
        if let audioUrl {
            await documentViewModel.uploadFile(fileURL: audioUrl, collection: "audio")
        }
    }
    
    private func onDismiss() {
        if !self.defaultDismiss {
            dismiss()
        }
    }
    
    private func resetForm() {
        message = ""
        audioUrl = nil
        selectedImages = []
        isRecordAudio = false
        
        documentViewModel.forgetUploaded()
    }
}

#Preview {
    ChatScreen(userId: 402)
}
