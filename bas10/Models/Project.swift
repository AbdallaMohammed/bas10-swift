import Foundation

struct ProjectAcceptedRequest: Codable, Identifiable {
    let id: Int
    let consultant: Consultant
    let start_at: String
    let remaining_hours: Int
    let remaining_formatted: String
    let created_at: String
    let created_at_formatted: String

    func consultantAsProjectUser() -> ProjectUser {
        return ProjectUser(id: consultant.id, name: consultant.name, avatar: consultant.avatar, type: consultant.type)
    }
}

struct ProjectInvitation: Codable {
    let start_at: String
    let end_at: String
    let duration: Int
    let date_month: String
    let date_day: String
}

struct ProjectUser: Codable, Identifiable {
    let id: Int
    let name: String
    let avatar: String
    let type: String
}

struct ProjectAuthorize: Codable {
    let start_meeting: Bool
}

struct ProjectMeeting: Codable {
    let is_call_ready: Bool
    let call_id: String?
}

struct ProjectRatingStatus: Codable {
    let is_rated_by_me: Bool
    let item: Rating?
}

struct Project: Codable, Identifiable, Equatable {
    let id: Int
    let name: String
    let description: String
    let invitation: ProjectInvitation
    let meeting: ProjectMeeting?
    let specialities: [Speciality]
    let categories: [Category]
    let status: String
    let status_localed: String
    let stage: String
    let stage_localed: String
    let user: ProjectUser
    let accepted_request: ProjectAcceptedRequest?
    let created_at: String
    let created_at_formatted: String
    let authorize: ProjectAuthorize?
    let cancelled_by: String?
    let cancellation_reason: String?
    let cancelled_by_user: Bool?
    let rating: ProjectRatingStatus?
    let is_video_meeting: Bool
    let total: Double
    let extension_price: Double

    func getConsultantId(_ user: User?) -> Int {
        return self.user.id == user?.id ? (self.accepted_request?.consultant.id ?? 0) : self.user.id
    }

    func getConsultant(_ userId: Int) -> ProjectUser {
       if self.user.id == userId {
           return self.accepted_request?.consultantAsProjectUser() ?? self.user
       }
       return self.user
    }

    func getParticipantById(_ userId: Int) -> ProjectUser {
        if self.user.id == userId {
            return self.user
        }
        return self.accepted_request?.consultantAsProjectUser() ?? self.user
    }

    func isCallReady() -> Bool {
        return self.meeting?.is_call_ready ?? false
    }

    func getCallId() -> String? {
        return self.meeting?.call_id
    }

    func getCallType() -> String {
        return "default"
    }

    func isStage(_ stage: String) -> Bool {
        return self.stage == stage
    }

    func isSelectConsultantsStage() -> Bool {
        return self.isStage("select_consultants")
    }

    func isStatus(_ status: String) -> Bool {
        return self.status == status
    }

    func isCompletedStatus() -> Bool {
        return self.isStatus("completed")
    }

    func isCancelledStatus() -> Bool {
        return self.isStatus("cancelled")
    }

    func canStartMeeting() -> Bool {
        return self.authorize?.start_meeting ?? false
    }

    func cannotStartMeeting() -> Bool {
        return !self.canStartMeeting() || self.isSelectConsultantsStage()
    }

    func getRemainingHours() -> Int {
        return self.accepted_request?.remaining_hours ?? 0
    }
    
    func isRatedByMe() -> Bool {
        return self.rating?.is_rated_by_me ?? false
    }
    
    func isNotRatedByMe() -> Bool {
        return !self.isRatedByMe()
    }
    
    func isFinalAndNotRatedByMe() -> Bool {
        return self.isStage("final") && self.isNotRatedByMe()
    }
    
    func isVideoMeeting() -> Bool {
        return self.is_video_meeting
    }
    
    static func == (lhs: Project, rhs: Project) -> Bool {
        return lhs.id == rhs.id
    }
}

struct ProjectByCallId: Codable {
    let project_id: Int
}
