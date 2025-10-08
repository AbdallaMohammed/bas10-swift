import Foundation

@MainActor
class CountryViewModel: ObservableObject {
    @Published var items: [Country] = []
    
    public func fetchCountries(name: String = "") async {
        do {
            let res = try await CountryService.list(name: name)
            items = res.data
        } catch {
            print(error)
        }
    }
}
