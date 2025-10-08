import SwiftUI

struct PhoneTextFieldCountryCardView: View {
    var country: Country
    
    var body: some View {
        HStack(alignment: .center, spacing: 4) {
            Image("icon_caret_down")
                .resizable()
                .frame(width: 12, height: 12)
            
            Text(country.key)
                .font(.alexandria16)
            
            CustomAsyncImage(
                url: country.flag,
                defaultIcon:
                    Image("flag_sa")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .cornerRadius(24),
                customImage: { image in
                    image
                        .resizable()
                        .frame(width: 24, height: 24)
                        .cornerRadius(24)
                }
            )
        }
    }
}

#Preview {
    PhoneTextFieldCountryCardView(country: Country.defaultCountry())
        .padding()
}
