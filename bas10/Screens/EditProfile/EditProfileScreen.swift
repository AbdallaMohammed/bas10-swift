import SwiftUI
import libPhoneNumber
import AutoResizingSheet
import Toasts

struct EditProfileScreen: View {
    private var phoneUtil: NBPhoneNumberUtil? = nil
    @ObservedObject var authenticationManager = AuthenticationManager.shared

    @ObservedObject private var specialityViewModel = SpecialityViewModel()
    @ObservedObject private var categoryViewModel = CategoryViewModel()
    @ObservedObject private var countryViewModel = CountryViewModel()
    @ObservedObject private var completeProfileViewModel = CompleteProfileViewModel()

    @State private var name: String = ""
    @State private var phone: String = ""
    @State private var email: String = ""
    @State private var birthdate: Date = Date()
    @State private var avatarToken: String? = nil
    @State private var selectedGender: String = ""
    @State private var selectedCountry: Country = Country.defaultCountry()
    @State private var bio: String = ""
    @State private var selectedSpecialities: [Int] = []
    @State private var selectedCategories: [Int] = []
    
    @State private var linkedinAccount: String = ""
    @State private var twitterAccount: String = ""

    @State private var countrySearchKeywoard: String = ""

    @State private var isCountriesSheetPresented: Bool = false
    @State private var showSuccessAlert: Bool = false
    
    @Environment(\.presentToast) var presentToast

    init() {
        if let phoneUtilInstance = NBPhoneNumberUtil.sharedInstance() {
            self.phoneUtil = phoneUtilInstance
        }
    }

    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 32) {
                AvatarUpload(onFinish: { token in
                    avatarToken = token
                })

                VStack(spacing: 16) {
                    TextFieldWithLabel(
                        label: "الاسم الكامل",
                        placeholder: "اسمك الكريم",
                        text: $name
                    )

                    TextFieldWithLabel(
                        label: "البريد الإلكتروني",
                        placeholder: "بريدك الإلكتروني",
                        text: $email
                    )

                    VStack(alignment: .leading, spacing: 8) {
                        Text("رقم الهاتف")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)

                        PhoneTextField(
                            phoneNumber: $phone,
                            selectedCountry: $selectedCountry,
                            isCountriesLoading: $countryViewModel.items.isEmpty,
                            isSheetPresented: $isCountriesSheetPresented,
                            bgColor: colorBasedOnTheme(colors: [.lightPurple, .lightGreen])
                        )
                    }

                    DatePickerFieldWithLabel(
                        label: "تاريخ الميلاد",
                        placeholder: "يوم - شهر - سنة",
                        date: $birthdate
                    )

                    GenderCheckboxView(
                        type: authenticationManager.user?.type ?? "customer",
                        selectedKey: $selectedGender
                    )

                    if UserPreferences.shared.isConsultantTheme {
                        AboutTextEditor(bio: $bio)

                        EditProfileSpecialities(
                            items: specialityViewModel.items,
                            selectedSpecialities: $selectedSpecialities
                        )

                        CompleteProfileCategories(
                            items: categoryViewModel.items,
                            selectedCategories: $selectedCategories,
                            spacing: 8
                        )

                        CreateCategoryButton(
                            specialities: getOnlySelectedSpecialities(),
                            onCreateNew: { newCategoryId in
                                Task {
                                    await categoryViewModel.fetchCategories(specialities: selectedSpecialities)
                                    selectedCategories.append(newCategoryId)
                                }
                            }
                        )

                        Divider()
                            .overlay(Color.darkGray)
                        
                        EditSocialAccountLinks(
                            twitterAccount: $twitterAccount,
                            linkedinAccount: $linkedinAccount
                        )

                        EditProfileNavigationLink(
                            text: "الشهادات",
                            destination: "/edit_certificates"
                        )

                        EditProfileNavigationLink(
                            text: "الخبرات",
                            destination: "/edit_experiences"
                        )
                    }

                    VStack(spacing: 16) {
                        CustomButton(
                            text: "حفظ",
                            action: onSubmit,
                            isLoading: completeProfileViewModel.isLoading
                        )

                        DeleteAccountButton()
                    }
                }
            }
            .padding(.vertical, 32)
        }
        .padding(.horizontal, 16)
        .withNavigationHeader(text: "الملف الشخصي")
        .backgroundBasedOnTheme(colors: [.white, .greenWhity])
        .autoResizingSheet(isPresented: $isCountriesSheetPresented) {
            CountriesBottomSheet(
                items: countryViewModel.items,
                type: authenticationManager.user?.type ?? "customer",
                isSheetPresented: $isCountriesSheetPresented,
                text: $countrySearchKeywoard,
                selectedCountry: $selectedCountry
            )
        }
        .onAppear {
            Task {
                loadCountries()

                await specialityViewModel.loadInitialPage()

                if let user = authenticationManager.user, let phoneUtil = phoneUtil {
                    let phone_code = user.phone_code ?? ""

                    name = user.name
                    email = user.email
                    phone = try phoneUtil.format(phoneUtil.parse(user.phone, defaultRegion: phone_code), numberFormat: .NATIONAL)

                    selectedCountry = user.country ?? Country.defaultCountry()
                    selectedGender = user.gender ?? ""

                    let dateFormatter = DateFormatter()
                    dateFormatter.dateFormat = "yyyy-MM-dd'T'HH:mm:ss.SSSSSSZ"
                    dateFormatter.locale = Locale(identifier: "en_US_POSIX")
                    dateFormatter.timeZone = TimeZone(secondsFromGMT: 0)

                    if let bdate = user.birthdate, let date = dateFormatter.date(from: bdate) {
                        birthdate = date
                    }

                    bio = user.bio ?? ""

                    selectedSpecialities = user.specialities?.map { speciality in speciality.id } ?? []
                    selectedCategories = user.categories?.map { category in category.id } ?? []
                    
                    twitterAccount = user.accounts?.twitter ?? ""
                    linkedinAccount = user.accounts?.linkedin ?? ""
                }
            }
        }
        .onChange(of: selectedSpecialities) { newValue in
            if newValue.count > 4 {
                selectedSpecialities.removeLast()
                showSpecialitiesLimitToast()
                return
            }
            
            Task {
                await categoryViewModel.fetchCategories(specialities: newValue)
            }
        }
        .onChange(of: selectedCategories) { newValue in
            if newValue.count > 10 {
                selectedCategories.removeLast()
                showCategoriesLimitToast()
            }
        }
        .alert(isPresented: $showSuccessAlert) {
            Alert(title: Text("تم حفظ التعديلات بنجاح."))
        }
    }

    private func loadCountries(name: String = "") {
        Task {
            await countryViewModel.fetchCountries(name: name)
        }
    }

    private func onSubmit() {
        guard let user = authenticationManager.user else { return }
        
        if selectedSpecialities.count > 4 {
            showSpecialitiesLimitToast()
            return
        }
        
        if selectedCategories.count > 10 {
            showCategoriesLimitToast()
            return
        }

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
                avatar: avatarToken,
                twitterAccount: twitterAccount,
                linkedinAccount: linkedinAccount
            )
            
            try await AuthenticationManager.shared.updateLocalProfile()

            showSuccessAlert.toggle()
        }
    }

    private func getOnlySelectedSpecialities() -> [Speciality] {
        return specialityViewModel.items.filter { speciality in
            return selectedSpecialities.contains(speciality.id)
        }
    }
    
    private func showSpecialitiesLimitToast() {
        presentToast(ToastValue(
            icon: Image(systemName: "circle.slash"),
            message: "لا يمكنك تحديد أكثر من ٤ مجالات"
        ))
    }
    
    private func showCategoriesLimitToast() {
        presentToast(ToastValue(
            icon: Image(systemName: "circle.slash"),
            message: "لا يمكنك تحديد أكثر من ١٠ تخصصات"
        ))
    }
}

#Preview {
    EditProfileScreen()
}
