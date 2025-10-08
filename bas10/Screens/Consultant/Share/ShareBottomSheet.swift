import SwiftUI
import QRCode

struct ShareBottomSheet: View {
    var consultantSlug: String
    var consultantAvatar: String
    var consultantName: String

    var shareLink: String {
        "https://share.bas-10.com/\(consultantSlug)"
    }

    @Binding var isPresented: Bool

    @State private var showConfirmation = false

    var body: some View {
        BaseSheetView(title: "مشاركة") {
            ZStack(alignment: .top) {
                Color.greenWhity.ignoresSafeArea(.all)

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 36) {
                        VStack(spacing: 16) {
                            AvatarView(
                                url: consultantAvatar,
                                placeholder: Image("icon_avatar"),
                                size: 72,
                                bgColor: .mainGreen
                            )

                            Text(consultantName)
                                .font(.alexandria22)
                                .foregroundColor(.mainGreen)

                            QRCodeViewUI(
                                content: shareLink,
                                foregroundColor: CGColor(srgbRed: 0, green: 0.76, blue: 0.63, alpha: 1.0),
                                pixelStyle: QRCode.PixelShape.Circle(),
                                eyeStyle: QRCode.EyeShape.Squircle()
                            )
                            .frame(width: 200, height: 200)

                            Text(shareLink)
                                .font(.alexandria14)
                                .foregroundColor(.darkGray)
                                .padding(.vertical, 16)
                                .padding(.horizontal, 24)
                                .frame(maxWidth: .infinity, alignment: .trailing)
                                .background(Color.fromHexString("#F4F7F3"))
                                .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
                        }

                        HStack {
                            ShareActionButton(
                                text: "نسخ الرابط",
                                icon: "icon_link_simple",
                                action: {
                                    UIPasteboard.general.string = shareLink
                                    showConfirmation = true
                                }
                            )
                        }
                    }
                    .padding(.vertical, 12)
                }
            }
            .padding(.horizontal, 16)
            .alert("تم نسخ الرابط", isPresented: $showConfirmation) {
                Button("حسنًا", role: .cancel) { }
            }
        }
    }
}

#Preview {
    ShareBottomSheet(
        consultantSlug: "",
        consultantAvatar: "",
        consultantName: "",
        isPresented: .constant(false)
    )
}
