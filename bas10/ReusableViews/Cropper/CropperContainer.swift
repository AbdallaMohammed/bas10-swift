import SwiftUI

struct CropperContainer: View {
    private let imageToCrop: UIImage
    private let maskShape: MaskShape
    private let configuration: CropperConfiguration
    private let onComplete: (UIImage?) -> Void
    
    public init(
        imageToCrop: UIImage,
        maskShape: MaskShape,
        configuration: CropperConfiguration = CropperConfiguration(),
        onComplete: @escaping (UIImage?) -> Void
    ) {
        self.imageToCrop = imageToCrop
        self.maskShape = maskShape
        self.configuration = configuration
        self.onComplete = onComplete
    }
    
    public var body: some View {
        CropperView(
            image: imageToCrop,
            maskShape: maskShape,
            configuration: configuration,
            onComplete: onComplete
        )
    }
}
