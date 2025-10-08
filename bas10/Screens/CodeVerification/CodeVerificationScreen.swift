import SwiftUI
import SwiftUIRouter

struct CodeVerificationScreen: View {
    @EnvironmentObject private var navigator: Navigator
    
    @ObservedObject private var authenticationManager = AuthenticationManager.shared
    
    @State var type: String = "customer"
    let token: String
    let phoneNumber: String
    
    @State private var otpValue: [String] = ["", "", "", ""]
    
    @State private var isLoading: Bool = false
    @State private var otpValueError: String = ""    
    
    var body: some View {
        VStack(spacing: 40) {
            VStack(alignment: .leading, spacing: 24) {
                Text("إدخال رمز التحقق")
                    .font(.alexandria22)
                
                Text("لقد أرسلنا رمز تحقق مكون من 4 أرقام إلى رقم هاتفك \(phoneNumber) الرجاء إدخال رمز التحقق أدناه لتأكيد رقم الهاتف")
                    .font(.alexandria12)
                    .lineSpacing(2)
            }
            .padding(.top, 40)
            
            VStack(spacing: 16) {
                OTPTextField(
                    numberOfFields: 4,
                    otpValue: $otpValue,
                    errorMessage: otpValueError
                )
                
                CustomButton(
                    text: "استمرار",
                    action: onSubmitForm,
                    disabled: !otpValue.allSatisfy({ code in !code.isEmpty }),
                    bgColor: colorBasedOnType(type),
                    strokeColor: colorBasedOnType(type),
                    isLoading: isLoading
                )
            }
            
            Spacer()
            
            Text("تأكد من صحة رقم الهاتف أو تحقق من وجود تغطية شبكة جيدة")
                .font(.alexandria10)
                .foregroundStyle(Color.mainGray)
        }
        .padding([.bottom, .horizontal], 16)
        .backgroundBasedOnType(type, colors: [.whity, .greenWhity])
        .withNavigationHeader(
            items: { BetaVersionBadge(type: type) },
            showItems: true,
            itemsCenter: true,
            bgColor: colorBasedOnType(type, colors: [.lightPurple, .lightGreen])
        )
    }
    
    private func onSubmitForm() {
        Task {
            isLoading = true
            defer { isLoading = false }
            
            do {
                let res = try await UserService.verifyOtp(otpValue: otpValue.joined(), token: token)
                
                try await authenticationManager.logout()
                authenticationManager.login(user: res.data, token: token)
                
                type = res.data.type
                
                if (res.data.completed_profile) {
                    navigator.navigate("/home/"+(type == "customer" ? "consultants" : "projects"))
                } else {
                    navigator.navigate("/complete-profile")
                }
            } catch {
                otpValueError = error.localizedDescription
            }
        }
    }
}

#Preview {
    CodeVerificationScreen(token: "", phoneNumber: "+201010856725")
}
