import Foundation

@MainActor
class PaginationManager<Item>: ObservableObject {
    @Published var items: [Item] = []
    @Published var isLoading: Bool = false
    @Published var isEmpty: Bool = false

    private(set) var currentPage: Int = 1
    private(set) var hasMorePages: Bool = true

    func fetchPage(page: Int) async throws -> [Item] {
        fatalError("Subclasses must implement fetchPage.")
    }

    func loadInitialPage() async {
        guard !isLoading else { return }
        isLoading = true
        isEmpty = false
        hasMorePages = true
        currentPage = 1
        items.removeAll()
        defer { isLoading = false }

        do {
            let initialItems = try await fetchPage(page: 1)
            if initialItems.isEmpty {
                 isEmpty = true
             } else {
                 isEmpty = false
                 items = initialItems
                 currentPage = 2
             }
        } catch {
            print("Failed to load initial page: \(error)")
        }
    }

    func loadMoreIfNeeded(currentItem: Item) async {
        guard !isLoading, hasMorePages else { return }

        if let lastItem = items.last, currentItem as AnyObject === lastItem as AnyObject {
            isLoading = true
            defer { isLoading = false }

            do {
                let newItems = try await fetchPage(page: currentPage)
                if newItems.isEmpty {
                    hasMorePages = false
                } else {
                    items.append(contentsOf: newItems)
                    currentPage += 1
                }
            } catch {
                print("Failed to load more items: \(error)")
            }
        }
    }
}
