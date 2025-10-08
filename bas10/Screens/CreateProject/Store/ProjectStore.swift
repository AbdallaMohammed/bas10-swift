import Foundation

class ProjectStore: ObservableObject {
    @Published var project: Project?

    @Published var startAt: Date = Date()
    @Published var endAt: Date = Date()
}
