import SwiftUI

extension Color {
    static let mainPurple = Color("PurpleColor")
    static let mainGreen = Color("GreenColor")
    static let lightPurple = Color("LightPurpleColor")
    static let lightGreen = Color("LightGreenColor")
    static let mainGray = Color("GrayColor")
    static let darkGray = Color("DarkGrayColor")
    static let lightWhite = Color("LightWhite")
    static let whity = Color("Whity")
    static let greenWhity = Color("GreenWhity")
    static let mainRed = Color("RedColor")
    static let lightGray = Color("LightGray")
    
    static func fromHexString(_ hex:String) -> Color {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")
        
        var rgbValue: UInt64 = 0
        scanner.scanHexInt64(&rgbValue)
        
        let r = Double((rgbValue & 0xFF0000) >> 16) / 255.0
        let g = Double((rgbValue & 0x00FF00) >> 8) / 255.0
        let b = Double(rgbValue & 0x0000FF) / 255.0
        
        return Color(red: r, green: g, blue: b)
    }
}
