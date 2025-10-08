import SwiftUI
import SwiftUIRouter

struct DeleteAccountButton: View {
    @EnvironmentObject var navigator: Navigator

    @ObservedObject var authenticationManager = AuthenticationManager.shared
    @ObservedObject var profileViewModel = ProfileViewModel()

    @State var showDeleteConfirmation: Bool = false

    var body: some View {
        Button(action: {
            showDeleteConfirmation.toggle()
        }, label: {
            if profileViewModel.isLoading {
                ProgressView()
                    .frame(width: 24, height: 24)
            } else {
                Text("حذف حسابي")
                    .font(.alexandria14)
                    .foregroundColor(.mainRed)
            }
        })
        .disabled(profileViewModel.isLoading)
        .confirmationDialog("هل أنت متأكد أنك تريد حذف حسابك نهائياً؟", isPresented: $showDeleteConfirmation) {
            Button("تأكيد", role: .destructive) {
                onDeleteAccount()
            }
            Button("إلغاء", role: .cancel) {}
        } message: {
            Text("سيتم حذف كافة البيانات ولن تتمكن من التراجع عن هذا القرار لاحقاً")
                .font(.alexandria14)
        }
    }

    private func onDeleteAccount() {
        Task {
            do {
                await profileViewModel.deleteAccount()
                try await authenticationManager.logout()

                navigator.clear()
                navigator.navigate("/home/projects")
            } catch {
                print(error)
            }
        }
        showDeleteConfirmation = false
    }
}

#Preview {
    DeleteAccountButton()
}
