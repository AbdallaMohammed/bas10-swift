import SwiftUI
import SwiftUIRouter
import libPhoneNumber
import AutoResizingSheet

struct AuthenticationScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    private var phoneUtil: NBPhoneNumberUtil? = nil

    @StateObject var authViewModel = AuthViewModel()

    @StateObject private var authenticationManager = AuthenticationManager.shared
    @StateObject private var countryViewModel = CountryViewModel()

    @State var type: String = "customer"

    @State private var phoneNumber: String = ""
    @State private var selectedCountry: Country = Country.defaultCountry()
    @State private var isCountriesSheetPresented: Bool = false
    @State private var isAuthTypesSheetPresented: Bool = false
    @State private var countrySearchKeywoard: String = ""

    @Environment(\.dismiss) var dismiss

    init(type: String = "customer") {
        self.type = type

        if let phoneUtilInstance = NBPhoneNumberUtil.sharedInstance() {
            self.phoneUtil = phoneUtilInstance
        }
    }

    var body: some View {
        VStack {
            VStack(spacing: 40) {
                VStack(spacing: 24) {
                    AuthenticationOptionsMenu(type: $type)

                    Image("icon_logo")
                        .resizable()
                        .frame(width: 80, height: 60)

                    VStack(spacing: 4) {
                        Text(type == "customer" ? "حساب باذر" : "حساب بستاني")
                            .font(.alexandria22)

                        if type == "consultant" {
                            Text("البستاني عندنا هو الخبير أو المتخصص أو المستشار في مجاله")
                                .font(.alexandria14)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.fromHexString("#8E918F"))
                        } else {
                            Text("الباذر عندنا هو الطالب لاستشاره")
                                .font(.alexandria14)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.fromHexString("#8E918F"))
                        }
                    }
                }

                VStack(spacing: 24) {
                    VStack(alignment: .leading, spacing: 8) {
                        PhoneTextField(
                            phoneNumber: $phoneNumber,
                            error: authViewModel.errorMessage,
                            selectedCountry: $selectedCountry,
                            isCountriesLoading: $countryViewModel.items.isEmpty,
                            isSheetPresented: $isCountriesSheetPresented,
                            bgColor: colorBasedOnType(type, colors: [.lightPurple, .lightGreen])
                        )

                        Text("سنرسل لك رمز تحقق عبر رسالة نصية")
                            .font(.alexandria10)
                            .foregroundColor(.mainGray)
                    }

                    CustomButton(
                        text: "استمرار",
                        action: {
                            isAuthTypesSheetPresented = true
                        },
                        disabled: phoneNumber.isEmpty || !isPhoneNumberValid(),
                        bgColor: colorBasedOnType(type),
                        strokeColor: colorBasedOnType(type),
                        isLoading: authViewModel.isLoading
                    )
                }

                DividerWithText(text: "أو", horizontalSpacing: 1)

                AuthenticateWithSocialMedia(type: type)
            }
            .onChange(of: authViewModel.isLoggedIn) { boolVal in
                if boolVal {
                    let token = authViewModel.loggedUserToken
                    navigator.navigate("/code_verification/"+type+"/"+token+"/"+phoneNumber)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(16)
        .withNavigationHeader(
            items: { BetaVersionBadge(type: type) },
            showItems: true,
            itemsCenter: true,
            bgColor: colorBasedOnType(type, colors: [.lightPurple, .lightGreen])
        )
        .backgroundBasedOnType(type, colors: [.whity, .greenWhity])
        .onAppear {
            loadCountries()
        }
        .autoResizingSheet(isPresented: $isCountriesSheetPresented) {
            CountriesBottomSheet(
                items: countryViewModel.items,
                type: type,
                isSheetPresented: $isCountriesSheetPresented,
                text: $countrySearchKeywoard,
                selectedCountry: $selectedCountry
            )
        }
        .autoResizingSheet(isPresented: $isAuthTypesSheetPresented) {
            AuthTypesBottomSheet(
                type: type,
                isSheetPresented: $isAuthTypesSheetPresented,
                action: onSubmitForm
            )
        }
        .onChange(of: countrySearchKeywoard) { newKeyword in
            loadCountries(name: newKeyword)
        }
        .onTapGesture {
            self.endTextEditing()
        }
    }

    private func loadCountries(name: String = "") {
        Task {
            await countryViewModel.fetchCountries(name: name)
        }
    }

    private func isPhoneNumberValid() -> Bool {
        guard let phoneUtil = phoneUtil else { return false }
        do {
            let parsedNumber = try phoneUtil.parse(phoneNumber, defaultRegion: selectedCountry.code)
            return phoneUtil.isValidNumber(parsedNumber)
        } catch {
            print("Failed to parse phone number: \(error)")
            return false
        }
    }

    private func onSubmitForm(messageType: String) {
        guard let phoneUtil = phoneUtil else { return }

        Task {
            let parsedNumber = try phoneUtil.parse(phoneNumber, defaultRegion: selectedCountry.code)
            let phone = try phoneUtil.format(parsedNumber, numberFormat: .E164)

            await authViewModel.signInWithPhone(
                type: type,
                phone: phone,
                phoneCode: selectedCountry.code,
                messageType: messageType
            )
        }
    }
}

#Preview {
    AuthenticationScreen()
}
