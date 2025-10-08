import SwiftUI
import SwiftUIRouter
import libPhoneNumber
import AutoResizingSheet

struct ConsultantCompleteProfileScreen: View {
    @EnvironmentObject private var navigator: Navigator

    var type = "consultant"

    let totalSteps: Int = 8
    @State var currentStep: Int = 1

    private var phoneUtil: NBPhoneNumberUtil? = nil

    @ObservedObject private var authenticationManager = AuthenticationManager.shared
    @ObservedObject private var completeProfileViewModel = CompleteProfileViewModel()
    @ObservedObject private var specialityViewModel = SpecialityViewModel()
    @ObservedObject private var categoryViewModel = CategoryViewModel()
    @ObservedObject private var countryViewModel = CountryViewModel()

    @State private var name: String = ""
    @State private var phone: String = ""
    @State private var email: String = ""
    @State private var birthdate: Date = Date()
    @State private var selectedGender: String = ""
    @State private var selectedSpecialities: [Int] = []
    @State private var selectedCategories: [Int] = []
    @State private var selectedCountry: Country = Country.defaultCountry()
    @State private var bio: String = ""
    @State private var avatarToken: String? = nil
    @State private var certificates: [CertificateInput] = [
        CertificateInput(year: "", issuer: "", certificate: "")
    ]
    @State private var experiences: [ExperienceInput] = [
        ExperienceInput(job_title: "", issuer: "", year: "")
    ]

    @State private var countrySearchKeywoard: String = ""

    @State private var isConditionsAccepted: Bool = false
    @State private var isCountriesSheetPresented: Bool = false

    init() {
        if let phoneUtilInstance = NBPhoneNumberUtil.sharedInstance() {
            self.phoneUtil = phoneUtilInstance
        }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 40) {
                Text("عرفنا بشخصك الكريم")
                    .font(.alexandria20)
                    .padding(.top, 40)
                    .frame(maxWidth: .infinity, alignment: .leading)

                VStack(spacing: 16) {
                    if currentStep == 1 {
                        stepOne
                    } else if currentStep == 2 {
                        stepTwo
                    } else if currentStep == 3 {
                        stepThree
                    } else if currentStep == 4 {
                        stepFour
                    } else if currentStep == 5 {
                        stepFive
                    } else if currentStep == 6 {
                        stepSix
                    } else if currentStep == 7 {
                        stepSeven
                    } else {
                        stepEight
                    }

                    controlButtons
                }
            }
        }
        .padding(.horizontal, 16)
        .withNavigationHeader(items: {
            navigationHeaderTools
        }, showItems: true, onDismiss: {
            if currentStep > 1 {
                currentStep -= 1
            } else {
                onLogout()
            }
        }, defaultDismiss: false, content: {
            CapsuleProgressBar(
                totalSteps: totalSteps,
                currentStep: currentStep
            )
        })
        .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
        .onChange(of: completeProfileViewModel.profileCompleted) { boolVal in
            if boolVal {
                navigator.navigate("/home/projects")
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

    private var navigationHeaderTools: some View {
        HStack(spacing: 8) {
            Button(action: {}, label: {
                Image("icon_question")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColor(.darkGray)
            })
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

            VStack(alignment: .leading) {
                Toggle(isOn: $isConditionsAccepted) {
                    HStack(spacing: 4) {
                        Text("أوافق على")
                            .font(.alexandria12)
                            .foregroundColor(.darkGray)

                        Button(action: {
                            if let url = URL(string: "https://bas-10.com/terms-and-conditions?for=mobile") {
                                UIApplication.shared.open(url)
                            }
                        }) {
                            Text("الشروط والأحكام")
                                .font(.alexandria12)
                                .foregroundColor(.mainGreen)
                                .underline()
                        }
                    }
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

            GenderCheckboxView(type: "consultant", selectedKey: $selectedGender)
        }
    }

    private var stepThree: some View {
        VStack(spacing: 16) {
            CompleteProfileSpecialities(
                items: specialityViewModel.items,
                selectedSpecialities: $selectedSpecialities
            )
        }
        .onAppear {
            Task {
                await specialityViewModel.loadInitialPage()
            }
        }
    }

    private var stepFour: some View {
        VStack(spacing: 16) {
            CompleteProfileCategories(
                items: categoryViewModel.items,
                selectedCategories: $selectedCategories
            )

            CreateCategoryButton(
                specialities: specialityViewModel.items,
                onCreateNew: { newCategoryId in
                    Task {
                        await categoryViewModel.fetchCategories(specialities: selectedSpecialities)
                        selectedCategories.append(newCategoryId)
                    }
                }
            )
        }
        .onAppear {
            Task {
                await categoryViewModel.fetchCategories(specialities: selectedSpecialities)
            }
        }
    }

    private var stepFive: some View {
        ConsultantCertificates(certificates: $certificates)
    }

    private var stepSix: some View {
        ConsultantExperiences(experiences: $experiences)
    }

    private var stepSeven: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("صورتك الشخصية")
                .font(.alexandria14)
                .foregroundColor(.darkGray)
                .frame(maxWidth: .infinity, alignment: .leading)

            AvatarUpload(
                avatarSize: 200,
                plusIconSize: 28,
                plusIconOffset: 10
            ) { token in
                avatarToken = token
            }
            .frame(maxWidth: .infinity, alignment: .center)
        }
    }

    private var stepEight: some View {
        AboutTextEditor(bio: $bio)
    }

    private var controlButtons: some View {
        VStack {
            if currentStep < totalSteps {
                CustomButton(
                    text: "التالي",
                    action: { currentStep += 1 },
                    disabled: !isStepCompleted()
                )
            } else {
                CustomButton(
                    text: "إرسال النموذج",
                    action: onSubmitForm,
                    disabled: !isStepCompleted(),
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
                gender: selectedGender,
                specialities: selectedSpecialities,
                categories: selectedCategories,
                bio: bio,
                certificates: certificates,
                experiences: experiences,
                avatar: avatarToken
            )
        }
    }

    private func isStepCompleted() -> Bool {
        switch (currentStep) {
        case 1:
            return !name.isEmpty && !email.isEmpty && isConditionsAccepted
        case 2:
            return !selectedGender.isEmpty
        case 3:
            return !selectedSpecialities.isEmpty
        case 4:
            return !selectedCategories.isEmpty
        case 5:
            return certificates.allSatisfy { !$0.year.isEmpty && !$0.issuer.isEmpty && !$0.certificate.isEmpty }
        case 6:
            return experiences.allSatisfy { !$0.job_title.isEmpty && !$0.issuer.isEmpty && !$0.year.isEmpty }
        case 7:
            return avatarToken != nil
        case 8:
            return !bio.isEmpty
        default:
            return false
        }
    }

    private func onLogout() {
        Task {
            try await authenticationManager.logout(request: true)
        }
        navigator.clear()
        navigator.navigate("/home/consultants")
    }
}

#Preview {
    ConsultantCompleteProfileScreen()
}
