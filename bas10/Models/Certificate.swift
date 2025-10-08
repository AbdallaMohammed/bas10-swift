import Foundation

struct Certificate: Codable, Identifiable {
    let id: Int
    let year: String?
    let issuer: String?
    let certificate: String?
}

struct CertificateInput: Encodable, Identifiable {
    var id = UUID()
    var year: String
    var issuer: String
    var certificate: String
}
