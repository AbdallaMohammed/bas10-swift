import Foundation

class ConsultantService {    
    static func show(consultantId: Int) async throws -> DefaultResponse<Consultant> {
        try await NetworkManager.shared.request(
            ConsultantEndpoints.show(id: consultantId),
            type: DefaultResponse<Consultant>.self
        )
    }
    
    static func ratings(consultantId: Int) async throws -> DefaultResponse<[Rating]> {
        try await NetworkManager.shared.request(
            ConsultantEndpoints.ratings(id: consultantId),
            type: DefaultResponse<[Rating]>.self
        )
    }
    
    static func schedules(consultantId: Int, date: String) async throws -> DefaultResponse<[Schedule]> {
        try await NetworkManager.shared.request(
            ConsultantEndpoints.schedules(id: consultantId, date: date),
            type: DefaultResponse<[Schedule]>.self
        )
    }
    
    static func reportProfile(
        consultantId: Int,
        title: String,
        reason: String
    ) async throws -> Void {
        try await NetworkManager.shared.request(
            ConsultantEndpoints.reportProfile(
                id: consultantId,
                title: title,
                reason: reason
            )
        )
    }
}
