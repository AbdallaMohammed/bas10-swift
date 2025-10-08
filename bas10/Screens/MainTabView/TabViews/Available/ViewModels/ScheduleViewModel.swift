import Foundation

@MainActor
class ScheduleViewModel: ObservableObject {
    @Published var isLoading: Bool = false
    @Published var schedules: [Schedule] = []

    public func update(schedules: [ScheduleForm]) async {
        isLoading = true
        defer { isLoading = false }

        do {
            try await UserService.updateSettings(schedules: schedules)
        } catch {
            print(error)
        }
    }

    public func markAsOnline(onlineMinutes: Int) async {
        isLoading = true
        defer { isLoading = false }

        do {
            try await OnlineService.markAsOnline(onlineMinutes: onlineMinutes)
        } catch {
            print(error)
        }
    }

    public func markAsOffline() async {
        isLoading = true
        defer { isLoading = false }

        do {
            try await OnlineService.markAsOffline()
        } catch {
            print(error)
        }
    }
    
    public func getSchedules(consultantId: Int, date: String = "") async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await ConsultantService.schedules(
                consultantId: consultantId,
                date: date
            )
            schedules = res.data
        } catch {
            print(error)
        }
    }
}
