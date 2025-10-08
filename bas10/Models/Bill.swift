import Foundation

struct Bill: Codable, Identifiable {
    let id: Int
    let amount: Double
    let invoice_url: String?
}
