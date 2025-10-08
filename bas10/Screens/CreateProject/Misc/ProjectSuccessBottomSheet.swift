import SwiftUI
import EventKit

struct ProjectSuccessBottomSheet: View {
    @Binding var isPresented: Bool
    
    let project: Project
    let startAt: Date
    let endAt: Date
    var isRequestSchedule: Bool = false
    
    @StateObject private var eventsManager = EventStoreManager()
    
    @State private var showCalendarSuccessAlert: Bool = false
    
    var body: some View {
        BaseSheetView(title: "") {
            VStack(spacing: 16) {
                Image("icon_check_large")
                    .resizable()
                    .frame(width: 80, height: 80)
                
                VStack(spacing: 8) {
                    Text(isRequestSchedule ? "تم إرسال طلبك بنجاح!" : "بذرتك الآن في طريقها للنمو!")
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)
                    
                    Text(isRequestSchedule ? "سنبلغك بمجرد الموافقة عليه" : "كن مستعداً وجاهزاً قبل الجلسة بوقت كاف.")
                        .font(.alexandria14)
                        .foregroundColor(.mainGray)
                }
                
                Spacer()
                
                HStack(spacing: 28) {
                    if isRequestSchedule {
                        CustomButton(
                            text: "تم",
                            action: onClose,
                            isFullWidth: true
                        )
                    } else {
                        CustomButton(
                            text: "أضف البذرة للتقويم",
                            action: { addEventToCalendar(project) }
                        )

                        Button("تم", action: onClose)
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                }
                .padding(16)
                .background(Color.whity)
            }
        }
        .alert(isPresented: $showCalendarSuccessAlert) {
            Alert(
                title: Text("تنبيه!"),
                message: Text("تم إضافة البذرة ك تذكير ضمن التقويم"),
                dismissButton: .default(Text("موافق"))
            )
        }
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func addEventToCalendar(_ event: Project) {
        eventsManager.requestCalendarAccess { granted in
            if granted {
                eventsManager.addEvent(
                    date: startAt,
                    endDate: endAt,
                    title: event.name
                )
            }
            showCalendarSuccessAlert = true
            onClose()
        }
    }
}
