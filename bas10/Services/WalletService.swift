import Foundation

class WalletService {
    static func wallet() async throws -> DefaultResponse<Wallet> {
        try await NetworkManager.shared.request(
            WalletEndpoints.wallet,
            type: DefaultResponse<Wallet>.self
        )
    }
    
    static func charge(amount: Double, projectId: Int? = nil) async throws -> DefaultResponse<Bill> {
        try await NetworkManager.shared.request(
            WalletEndpoints.charge(amount: amount, projectId: projectId),
            type: DefaultResponse<Bill>.self
        )
    }
}
