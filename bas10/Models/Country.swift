import Foundation

struct Country: Codable, Identifiable {
    let id: Int
    let name: String
    let code: String
    let key: String
    let currency: String
    let flag: String
    let is_default: Bool
    
    static func defaultCountry() -> Country {
        return Country(
            id: 0,
            name: "Saudi Arabia",
            code: "SA",
            key: "+966",
            currency: "SAR",
            flag: "",
            is_default: true
        )
    }
    
    static func fromPhoneCode(_ phoneCode: String, _ key: String) -> Country {
        return Country(
            id: 0,
            name: phoneCode,
            code: phoneCode,
            key: key,
            currency: phoneCode,
            flag: "",
            is_default: true
        )
    }
}
