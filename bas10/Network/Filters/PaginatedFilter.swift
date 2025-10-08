import Pigeon

protocol PaginatedFilter: Codable {
    var page: Int? { get set }
    
    mutating func setPage(page: Int)
    func hasPage() -> Bool
    func getPageOr(page: Int) -> Int
}

public struct OneNumericPaginatedQueryKey: PaginatedQueryKey {
    public let current: Int
    
    public var queryKeyValue: String {
        current.description
    }
    
    public var first: OneNumericPaginatedQueryKey {
        OneNumericPaginatedQueryKey(current: 1)
    }
    
    public var next: OneNumericPaginatedQueryKey {
        OneNumericPaginatedQueryKey(current: current + 1)
    }
    
    public init(current: Int) {
        self.current = current
    }
}
