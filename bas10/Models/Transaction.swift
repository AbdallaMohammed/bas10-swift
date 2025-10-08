import Foundation

struct TransactionUser: Codable, Identifiable {
    let id: Int
    let name: String
    let avatar: String
}

struct WalletTransaction: Codable, Identifiable {
    let id: Int
    let name: String
    let confirmed: Bool
    let amount: Double
    let type: String
    let user: TransactionUser
    let created_at: String
    let created_at_formatted: String
    
    func isDeposit() -> Bool {
        return self.type == "deposit"
    }
}
