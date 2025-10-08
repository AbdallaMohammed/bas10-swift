import Foundation

@MainActor
class CategoryViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var items: [Category] = []
    
    public func fetchCategories(specialities: [Int], consultantId: Int = 0) async {
        do {
            let res = try await CategoryService.list(specialities: specialities, consultantId: consultantId)
            items = res.data
        } catch {
            print(error)
        }
    }
    
    public func createCategory(name: String, specialityId: Int) async -> Int {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await CategoryService.create(name: name, specialityId: specialityId)
            return res.data.id
        } catch {
            print(error)
        }
        
        return 0
    }
}
