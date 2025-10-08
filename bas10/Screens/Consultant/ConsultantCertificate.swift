import SwiftUI

struct ConsultantCertificate: View {
    var certificate: Certificate

    var body: some View {
        HStack {
            HStack(alignment: .center, spacing: 8) {
                Image("icon_certificate_fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.mainGreen)

                Text(certificate.certificate ?? "")
                    .font(.alexandria12)
                    .lineLimit(1)
            }
            Spacer()
            Text(certificate.issuer ?? "")
                .font(.alexandria10)
                .foregroundStyle(Color.mainGray)
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .background(Color.lightGreen)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
}

