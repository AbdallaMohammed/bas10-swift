import SwiftUI

struct CountrySelectCardView: View {
    var type: String
    var country: Country
    var onSelect: (_ country: Country) -> Void
    
    var body: some View {
        Button(action: {
            onSelect(country)
        }) {
            HStack(alignment: .center, spacing: 16) {
                CustomAsyncImage(
                    url: country.flag,
                    defaultIcon:
                        Image("flag_sa")
                            .resizable()
                            .frame(width: 40, height: 40)
                            .cornerRadius(40),
                    customImage: { image in
                        image
                            .resizable()
                            .frame(width: 40, height: 40)
                            .cornerRadius(40)
                    }
                )
                
                Text(country.name)
                    .font(.alexandria16)
                    .foregroundStyle(Color.darkGray)
                
                Spacer()
                
                Text(country.key)
                    .font(.alexandria14)
                    .foregroundStyle(Color.darkGray)
            }
            .padding(.vertical, 8)
            .padding(.horizontal, 16)
            .backgroundBasedOnType(type, colors: [.lightPurple, .lightGreen])
            .cornerRadius(16)
        }
    }
}

#Preview {
    CountrySelectCardView(type: "customer", country: Country.defaultCountry(), onSelect: { country in })
}
