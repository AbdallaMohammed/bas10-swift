import SwiftUI

struct CountriesBottomSheet: View {
    var items: [Country]
    var type: String = "customer"
    
    @Binding var isSheetPresented: Bool
    @Binding var text: String
    @Binding var selectedCountry: Country
    
    var body: some View {
        BaseSheetView(title: "تحديد الدولة") {
            ZStack(alignment: .top) {
                type == "customer" ? Color.whity.ignoresSafeArea(.all) : Color.greenWhity.ignoresSafeArea(.all)
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 16) {
                        TextFieldWithIcon(
                            icon: Image("icon_magnifying_glass"),
                            placeholder: "إبحث عن دولتك",
                            iconWidth: 24,
                            iconHeight: 24,
                            padding: 4,
                            radius: 32,
                            bgColor: colorBasedOnType(type, colors: [.lightPurple, .lightGreen]),
                            text: $text
                        )
                        
                        ForEach(items) { country in
                            CountrySelectCardView(type: type, country: country, onSelect: { country in
                                selectedCountry = country
                                onClose()
                            })
                        }
                    }
                    .padding(.top, 24)
                    .padding(.horizontal, 16)
                }
            }
        }
    }
    
    private func onClose() {
        isSheetPresented = false
    }
}

#Preview {
    CountriesBottomSheet(
        items: [],
        isSheetPresented: .constant(true),
        text: .constant(""),
        selectedCountry: .constant(Country.defaultCountry())
    )
}
