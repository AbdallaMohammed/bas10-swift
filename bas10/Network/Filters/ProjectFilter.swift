import Foundation

struct ProjectFilter: Codable, PaginatedFilter {
    var type: String
    var userType: String
    
    var page: Int? = nil
    
    func getOrDefaultUserType() -> String {
        return userType.isEmpty ? UserPreferences.shared.getStringUserType() : userType
    }
    
    func getOrDefaultType() -> String {
        return type.isEmpty ? (
            UserPreferences.shared.isCustomerTheme ? "waiting" : "seeding"
        ) : type
    }
    
    mutating func setPage(page: Int) {
        self.page = page
    }
    
    func hasPage() -> Bool {
        return page != nil
    }
    
    func getPageOr(page: Int) -> Int {
        return self.page ?? page
    }
}
