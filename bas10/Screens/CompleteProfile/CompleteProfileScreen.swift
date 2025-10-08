import SwiftUI
import SwiftUIRouter
import libPhoneNumber
import AutoResizingSheet

struct CompleteProfileScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    var stepsCount = 2
    var type = "customer"
    private var phoneUtil: NBPhoneNumberUtil? = nil

    @State var currentStep: Int = 1

    @ObservedObject private var authenticationManager = AuthenticationManager.shared
    @ObservedObject private var completeProfileViewModel = CompleteProfileViewModel()
    @ObservedObject private var countryViewModel = CountryViewModel()

    @State private var name: String = ""
    @State private var phone: String = ""
    @State private var email: String = ""
    @State private var birthdate: Date = Date()
    @State private var selectedGender: String = ""
    @State private var selectedCountry: Country = Country.defaultCountry()

    @State private var countrySearchKeywoard: String = ""

    @State private var isConditionsAccepted: Bool = false
    @State private var isMarketingEmailsAccepted: Bool = false
    @State private var isCountriesSheetPresented: Bool = false

    init() {
        if let phoneUtilInstance = NBPhoneNumberUtil.sharedInstance() {
            self.phoneUtil = phoneUtilInstance
        }
    }

    var body: some View {
        VStack(spacing: 40) {
            Text("إكمال الملف الشخصي")
                .font(.alexandria20)
                .padding(.top, 40)
                .frame(maxWidth: .infinity, alignment: .leading)

            VStack(spacing: 16) {
                if currentStep == 1 {
                    stepOne
                } else if currentStep == 2 {
                    stepTwo
                }

                controlButtons
            }
        }
        .padding(.horizontal, 16)
        .withNavigationHeader(onDismiss: {
            if currentStep > 1 {
                currentStep -= 1
            }
        }, defaultDismiss: false)
        .background(colorBasedOnTheme(colors: [.whity, .greenWhity]))
        .onChange(of: completeProfileViewModel.profileCompleted) { boolVal in
            if boolVal {
                navigator.navigate("/welcome")
            }
        }
        .onChange(of: completeProfileViewModel.errorMessage) { newValue in
            if !newValue.isEmpty {
                currentStep = 1
            }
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
        .onAppear {
            loadCountries()
        }
    }

    private var stepOne: some View {
        VStack(spacing: 16) {
            if let user = authenticationManager.user, user.phone == nil {
                PhoneTextField(
                    phoneNumber: $phone,
                    selectedCountry: $selectedCountry,
                    isCountriesLoading: $countryViewModel.items.isEmpty,
                    isSheetPresented: $isCountriesSheetPresented,
                    bgColor: colorBasedOnTheme(colors: [.lightPurple, .lightGreen])
                )
            }

            TextFieldWithLabel(
                label: "اسمك الكامل",
                placeholder: "أدخل اسمك الكامل",
                text: $name,
                keyboardType: .default
            )

            TextFieldWithLabel(
                label: "البريد الإلكتروني",
                placeholder: "أدخل بريدك الإلكتروني",
                text: $email,
                keyboardType: .emailAddress,
                error: completeProfileViewModel.errorMessage
            )

            VStack(alignment: .leading, spacing: 8) {
                Toggle(isOn: $isConditionsAccepted) {
                    Text("أوافق على الشروط والأحكام")
                        .font(.alexandria12)
                        .foregroundColor(.darkGray)
                }.toggleStyle(iOSCheckboxToggleStyle())

                Toggle(isOn: $isMarketingEmailsAccepted) {
                    Text("أوافق على تلقي رسائل تسويقية وعروض خاصة")
                        .font(.alexandria12)
                        .foregroundColor(.darkGray)
                }.toggleStyle(iOSCheckboxToggleStyle())
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }

    private var stepTwo: some View {
        VStack(spacing: 16) {
            DatePickerFieldWithLabel(
                label: "تاريخ الميلاد",
                placeholder: "يوم - شهر - سنة",
                date: $birthdate
            )

            GenderCheckboxView(selectedKey: $selectedGender)
        }
    }

    private var controlButtons: some View {
        VStack {
            if currentStep == 1 {
                VStack(spacing: 28) {
                    CustomButton(
                        text: "التالي",
                        action: { currentStep += 1 },
                        disabled: name.isEmpty || email.isEmpty || !isConditionsAccepted
                    )
                    
                    NavLink(to: "/home", replace: true) {
                        Text("تخطي")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                }
            } else if currentStep == 2 {
                CustomButton(
                    text: "إتمام التسجيل",
                    action: onSubmitForm,
                    disabled: name.isEmpty || email.isEmpty,
                    isLoading: completeProfileViewModel.isLoading
                )
            }
        }
    }

    private func loadCountries(name: String = "") {
        Task {
            await countryViewModel.fetchCountries(name: name)
        }
    }

    private func onSubmitForm() {
        guard let user = authenticationManager.user else { return }

        Task {
            var parsedPhone: String? = nil
            if let phoneUtil = phoneUtil, user.phone == nil {
                let parsedNumber = try phoneUtil.parse(phone, defaultRegion: selectedCountry.code)
                parsedPhone = try phoneUtil.format(parsedNumber, numberFormat: .E164)
            }

            await completeProfileViewModel.updateProfile(
                name: name,
                email: email,
                phone: parsedPhone,
                phoneCode: selectedCountry.code,
                date: birthdate,
                gender: selectedGender
            )
        }
    }
}

#Preview {
    CompleteProfileScreen()
}
