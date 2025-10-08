import Foundation

@MainActor
class ProjectViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var item: Project? = nil
    
    @Published var showAlert: Bool = false
    @Published var alert: String? = nil

    var authenticationManager = AuthenticationManager.shared

    public func getProject(projectId: Int) async {
        isLoading = true
        defer { isLoading = false }

        do {
            let res = try await ProjectService.show(projectId: projectId)
            item = res.data
        } catch {
            print(error)
        }
    }

    public func createProject(
        name: String,
        description: String,
        attachments: [String],
        consultants: [Int],
        specialities: [Int],
        categories: [Int],
        startAt: String,
        duration: Double,
        isVideoType: Bool = true,
        freeSession: Bool = false
    ) async {
        isLoading = true
        defer { isLoading = false }

        do {
            let res = try await ProjectService.create(
                name: name,
                description: description,
                attachments: attachments,
                consultants: consultants,
                specialities: specialities,
                categories: categories,
                startAt: startAt,
                duration: duration,
                isVideoType: isVideoType,
                freeSession: freeSession
            )
            item = res.data
        } catch {
            alert = error.localizedDescription
            showAlert = true
            print(error)
        }
    }

    public func canStartMeeting() -> Bool {
        return self.item?.canStartMeeting() ?? false
    }

    public func getCallId() -> String {
        return self.item?.getCallId() ?? ""
    }

    public func getCallType() -> String {
        return self.item?.getCallType() ?? "default"
    }

    public func getConsultantId(_ userId: Int) -> Int {
        return self.item?.getConsultant(userId).id ?? 0
    }
}
