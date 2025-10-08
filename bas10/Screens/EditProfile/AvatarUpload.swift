import SwiftUI
import PhotosUI
import PhotosPicker

struct AvatarUpload: View {
    var avatarSize: CGFloat = 120
    var plusIconSize: CGFloat = 18
    var plusIconOffset: CGFloat = 5
    
    var photoLibraryConfiguration: PHPickerConfiguration

    var authenticationManager = AuthenticationManager.shared

    @StateObject private var documentViewModel = DocumentViewModel()

    @State private var selectedImage: UIImage? = nil

    @State private var isShowingPhotoPicker = false
    @State private var isImageCropperPresented = false

    let onFinish: (String) -> Void
    
    init(
        avatarSize: CGFloat = 120,
        plusIconSize: CGFloat = 18,
        plusIconOffset: CGFloat = 5,
        onFinish: @escaping (String) -> Void
    ) {
        self.avatarSize = avatarSize
        self.plusIconSize = plusIconSize
        self.plusIconOffset = plusIconOffset
        
        photoLibraryConfiguration = .init()
        photoLibraryConfiguration.filter = .images
        photoLibraryConfiguration.selectionLimit = 1
        
        self.onFinish = onFinish
    }

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            AvatarView(
                url: documentViewModel.media.first?.url ?? authenticationManager.user?.avatar,
                placeholder: Image("icon_avatar"),
                size: avatarSize,
                bgColor: .clear
            )

            Button(action: {
                documentViewModel.forgetUploaded()
                isShowingPhotoPicker.toggle()
            }, label: {
                if documentViewModel.isLoading {
                    ProgressView()
                        .frame(width: plusIconSize, height: plusIconSize)
                } else {
                    Image("icon_plus")
                        .resizable()
                        .frame(width: plusIconSize, height: plusIconSize)
                        .foregroundColor(.darkGray)
                }
            })
            .padding(4)
            .backgroundBasedOnTheme(colors: [.lightPurple, .lightGreen])
            .clipShape(Circle())
            .offset(x: plusIconOffset)
        }
        .photosPickerSimple(isPresented: $isShowingPhotoPicker, configuration: photoLibraryConfiguration) { photos in
            if photos.count > 0 {
                selectedImage = photos.first
            }
        }
        .fullScreenCover(isPresented: $isImageCropperPresented) {
            if let image = selectedImage {
                CropperContainer(
                    imageToCrop: image,
                    maskShape: .circle,
                    configuration: CropperConfiguration(
                        cropImageCircular: false,
                        zoomSensitivity: 0.5
                    ),
                    onComplete: { croppedImage in
                        if let image = croppedImage {
                            Task {
                                await documentViewModel.uploadFile(
                                    uiImage: image,
                                    collection: "avatars"
                                )
                                onFinish(documentViewModel.tokens.first ?? "")
                            }

                            isImageCropperPresented = false
                        }
                    }
                )
            }
        }
        .onChange(of: selectedImage) { image in
            if image != nil {
                isImageCropperPresented = true
            }
        }
    }
}

#Preview {
    AvatarUpload { _ in }
}
