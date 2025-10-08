import SwiftUI

struct ChatDefaultSendBox: View {
    @Binding var message: String
    @Binding var images: [UIImage]
    let isLoading: Bool

    let onSubmit: () -> Void
    let onChangeType: () -> Void
    
    @State private var isPhotoPickerPresented: Bool = false
    
    var isMicrophoneIcon: Bool {
        message.isEmpty && images.isEmpty
    }
    
    init(
        message: Binding<String>,
        images: Binding<[UIImage]>,
        isLoading: Bool = false,
        onSubmit: @escaping () -> Void,
        onChangeType: @escaping () -> Void
    ) {
        _message = message
        _images = images

        self.isLoading = isLoading

        self.onSubmit = onSubmit
        self.onChangeType = onChangeType
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            loopSelectedImages
            
            HStack(spacing: 12) {
                chatTextField
                sendButton
            }
        }
        .padding(.vertical, 8)
        .padding(.horizontal, 16)
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
    }
    
    private var chatTextField: some View {
        HStack {
            TextField("أكتب ملاحظاتك", text: $message)
                .font(.alexandria12)
                .frame(maxWidth: .infinity)
                .disabled(isLoading)
            
            Spacer()
            
            Button(action: {
                isPhotoPickerPresented = true
            }, label: {
                Image("icon_paperclip")
                    .resizable()
                    .frame(width: 22, height: 22)
                    .foregroundColor(.darkGray)
            })
        }
        .foregroundColor(Color.fromHexString("#1D1B1E"))
        .padding(.vertical, 22)
        .padding(.horizontal, 24)
        .background(Color.fromHexString("#E6E1E6"))
        .clipShape(RoundedCorner(radius: 24, corners: .allCorners))
        .photosPickerSimple(isPresented: $isPhotoPickerPresented) { photos in
            if photos.count > 0 {
                images = photos
            }
        }
    }
    
    private var loopSelectedImages: some View {
        Group {
            if !images.isEmpty {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Array(images.enumerated()), id: \.offset) { index, image in
                            ZStack(alignment: .topTrailing) {
                                Image(uiImage: image)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 60, height: 60)
                                    .clipped()
                                    .cornerRadius(8)
                                
                                Button(action: {
                                    images.remove(at: index)
                                }, label: {
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.white)
                                        .background(.red)
                                        .clipShape(Circle())
                                })
                                .offset(x: 6, y: -6)
                                .disabled(isLoading)
                            }
                            .opacity(isLoading ? 0.4 : 1)
                        }
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
    }
    
    private var sendButton: some View {
        Button(action: {
            if isMicrophoneIcon {
                onChangeType()
            } else {
                onSubmit()
            }
        }, label: {
            if isLoading {
                ProgressView()
                    .frame(width: 24, height: 24)
            } else {
                Image(isMicrophoneIcon ? "icon_microphone" : "icon_paper_plane_right_fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.white)
                    .rotationEffect(isMicrophoneIcon ? .degrees(0) : .degrees(180))
            }
        })
        .disabled(isLoading)
        .frame(width: 40, height: 40)
        .backgroundBasedOnTheme()
        .clipShape(Circle())
    }
}
