import Foundation
import EventKit

class EventStoreManager: ObservableObject {
    public var events = [EKEvent]()
    let eventStore = EKEventStore()
    
    func requestCalendarAccess(completion: @escaping (Bool) -> Void) {
        if #available(iOS 17.0, *) {
            Task {
                do {
                    let accessGranted = try await eventStore.requestFullAccessToEvents()
                    DispatchQueue.main.async {
                        completion(accessGranted)
                    }
                } catch {
                    print("Error requesting access: \(error.localizedDescription)")
                    DispatchQueue.main.async {
                        completion(false)
                    }
                }
            }
        } else {
            eventStore.requestAccess(to: .event) { (granted, error) in
                if let error = error {
                    print("Error requesting access: \(error.localizedDescription)")
                }
                DispatchQueue.main.async {
                    completion(granted)
                }
            }
        }
    }
    
    func fetchEvent(date: Date) -> [EKEvent] {
        let start = Calendar.current.startOfDay(for: date)
        let end = Calendar.current.date(byAdding: .day, value: 1, to: start) ?? Date()
        let predicate = eventStore.predicateForEvents(withStart: start, end: end, calendars: nil)
        return eventStore.events(matching: predicate)
    }
    
    func setEventDate(date: Date) async throws {
        requestCalendarAccess { granted in
            if granted {
                self.events = self.fetchEvent(date: date)
            }
        }
    }
    
    func addEvent(date: Date, endDate: Date, title: String) {
        let event = EKEvent(eventStore: self.eventStore)
        event.calendar = eventStore.defaultCalendarForNewEvents
        event.title = title
        event.startDate = date
        event.endDate = endDate
        
        do {
            try self.eventStore.save(event, span: .thisEvent, commit: true)
        } catch {
            print("\(error)")
        }
    }
}
