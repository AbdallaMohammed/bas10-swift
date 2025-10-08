import SwiftUI

struct PhoneTextField: View {
    @Binding var phoneNumber: String
    var error: String = ""
    @Binding var selectedCountry: Country
    var isCountriesLoading: Bool
    @Binding var isSheetPresented: Bool
    
    var bgColor: Color = .lightPurple
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                TextField("رقم الهاتف", text: $phoneNumber)
                    .keyboardType(.phonePad)
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
                    .padding(.all, 8)
                
                Divider()
                    .frame(height: 24)
                    .background(Color.fromHexString("#8E918F"))
                    .padding(.trailing, 8)
                
                if !isCountriesLoading {
                    PhoneTextFieldCountryCardView(country: selectedCountry)
                        .onTapGesture {
                            isSheetPresented = true
                        }
                } else {
                    ProgressView()
                }
            }
            .padding()
            .background(bgColor)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .roundedCornerWithBorder(lineWidth: error.isEmpty ? 0 : 1, borderColor: .red, radius: 16, corners: .allCorners)
            
            if !error.isEmpty {
                Text(error)
                    .font(.alexandria10)
                    .foregroundColor(.red)
            }
        }
    }
}

#Preview {
    PhoneTextField(
        phoneNumber: .constant(""),
        error: "Please enter a valid phone",
        selectedCountry: .constant(Country.defaultCountry()),
        isCountriesLoading: false,
        isSheetPresented: .constant(false)
    )
    .padding()
}
