import Foundation

@MainActor
class WalletViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    
    @Published var billId: Int?
    @Published var wallet: Wallet?
    
    public func fetchWallet() async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await WalletService.wallet()
            wallet = res.data
        } catch {
            print(error)
        }
    }
    
    public func walletDeposit(amount: Double, projectId: Int? = nil) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await WalletService.charge(amount: amount, projectId: projectId)
            billId = res.data.id
        } catch {
            print(error)
        }
    }
    
    public func getPaymentUrl(projectId: Int? = nil) -> String {
        return "\(AppConfig.baseUrl.absoluteString)/payments/\(String(billId ?? 0))/moyasar?project_id=\(String(projectId ?? 0))"
    }
    
    public func getPaymentDoneUrl() -> String {
        return "\(AppConfig.baseUrl.absoluteString)/payments/\(String(billId ?? 0))/done"
    }
    
    public func getPaymentCancelUrl() -> String {
        return "\(AppConfig.baseUrl.absoluteString)/payments/\(String(billId ?? 0))/cancel"
    }
}
