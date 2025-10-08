import SwiftUI

struct ConsultantCertificates: View {
    @Binding var certificates: [CertificateInput]

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("المؤهلات الأكاديمية")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                        .frame(alignment: .leading)

                    ForEach(certificates.indices, id: \.self) { index in
                        DefaultTextField(
                            placeholder: "اسم المؤسسة التعليمية",
                            text: $certificates[index].issuer,
                            keyboardType: .default
                        )

                        DefaultTextField(
                            placeholder: "التخصص",
                            text: $certificates[index].certificate,
                            keyboardType: .default
                        )

                        DefaultTextField(
                            placeholder: "تاريخ التخرج",
                            text: $certificates[index].year,
                            keyboardType: .default
                        )

                        if index != 0 {
                            Button(action: {
                                certificates.remove(at: index)
                            }, label: {
                                HStack(spacing: 8) {
                                    Image("icon_minus")
                                        .resizable()
                                        .frame(width: 18, height: 18)
                                        .foregroundColor(.mainRed)

                                    Text("حذف المؤهل")
                                        .font(.alexandria14)
                                        .foregroundColor(.mainRed)
                                }
                            })
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        }

                        if index != certificates.count - 1 {
                            Divider()
                        }
                    }
                }

                Button(action: {
                    let newCertificate = CertificateInput(year: "", issuer: "", certificate: "")
                    certificates.append(newCertificate)
                }, label: {
                    HStack(spacing: 8) {
                        Image("icon_plus")
                            .resizable()
                            .frame(width: 18, height: 18)
                            .foregroundColor(.darkGray)

                        Text("إضافة مؤهل")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                    .padding(.vertical, 12)
                })
            }
        }
    }
}
