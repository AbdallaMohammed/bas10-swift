import Foundation

@MainActor
class CompleteProfileViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    
    @Published var profileCompleted: Bool = UserPreferences.shared.isProfileComplete
    
    func updateProfile(
        name: String? = nil,
        email: String? = nil,
        phone: String? = nil,
        phoneCode: String? = nil,
        date: Date? = nil,
        gender: String? = nil,
        specialities: [Int]? = nil,
        categories: [Int]? = nil,
        bio: String? = nil,
        certificates: [CertificateInput]? = nil,
        experiences: [ExperienceInput]? = nil,
        avatar: String? = nil,
        twitterAccount: String? = nil,
        linkedinAccount: String? = nil
    ) async {
        errorMessage = ""
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await UserService.update(
                name: name,
                email: email,
                phone: phone,
                phoneCode: phoneCode,
                date: date,
                gender: gender,
                specialities: specialities,
                categories: categories,
                bio: bio,
                certificates: certificates,
                experiences: experiences,
                avatar: avatar,
                twitterAccount: twitterAccount,
                linkedinAccount: linkedinAccount
            )
            
            AuthenticationManager.shared.user = res.data
            
            UserPreferences.shared.forgetUser()
            UserPreferences.shared.saveUser(user: res.data)
            UserPreferences.shared.setTheme(theme: res.data.type)

            UserPreferences.shared.isProfileComplete = res.data.completed_profile
            
            profileCompleted = res.data.completed_profile
        } catch {
            print(error)
            errorMessage = (error as! Errors).localizedDescription
        }
    }
}
