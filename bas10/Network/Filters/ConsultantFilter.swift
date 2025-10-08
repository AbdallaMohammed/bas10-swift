import Foundation

struct ConsultantFilter: Codable {
    var specialityId: Int? = nil
    var specialities: [Int] = []
    var categoryIds: [Int] = []
    var name: String = ""
    var date: String = ""
    
    func getSpecialitiesString() -> String {
        return (specialityId != nil) ? String(specialityId!) : specialities.map{ String($0) }.joined(separator: ",")
    }
    
    func getCategoriesString() -> String {
        return categoryIds.map{ String($0) }.joined(separator: ",")
    }
}
