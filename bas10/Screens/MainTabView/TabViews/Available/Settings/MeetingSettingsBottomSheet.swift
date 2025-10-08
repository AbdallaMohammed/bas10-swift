import SwiftUI

struct MeetingSettingsBottomSheet: View {
    @Binding var isPresented: Bool

    let authenticationUser = AuthenticationManager.shared.user

    @State private var videoMeetingOn: Bool
    @State private var meetingGenderOn: Bool
    @State private var freeSessionAvailable: Bool
    
    @State private var isLoading: Bool

    @State private var selectedPrice: Int = 0

    init(isPresented: Binding<Bool>) {
        _isPresented = isPresented

        self.videoMeetingOn = authenticationUser?.meeting_preferences?.video == true
        self.meetingGenderOn = authenticationUser?.meeting_preferences?.meeting_gender == true
        self.freeSessionAvailable = authenticationUser?.meeting_preferences?.free_session_available == true
        self.selectedPrice = authenticationUser?.session_cost ?? 0

        self.isLoading = false
    }

    var body: some View {
        BaseSheetView(title: "إعدادات الجلسة") {
            VStack {
                VStack(spacing: 32) {
                    VStack(spacing: 24) {
                        ToggleItem(
                            text: "هل ترغب في استقبال جلسات فيديو؟",
                            note: "قد يتحمل الباذر رسوم إضافية",
                            isOn: $videoMeetingOn
                        )

                        ToggleItem(
                            text: "عدم السماح باستقبال بذور من الجنس الآخر",
                            note: "لن تظهر لديهم مواعيدك المتاحة",
                            isOn: $meetingGenderOn
                        )
                        
                        ToggleItem(
                            text: "هل ترغب في استقبال جلسات مجانية؟",
                            note: "ستستقبل جلسة مجانية إسبوعياً بشكل عشوائي من المستخدمين الجدد في بستن",
                            isOn: $freeSessionAvailable
                        )
                    }

                    MeetingPriceSelector(selectedPrice: $selectedPrice)
                }
                .padding(.horizontal, 16)

                Spacer()

                VStack {
                    CustomButton(
                        text: "حفظ",
                        action: onSubmit,
                        isLoading: isLoading
                    )
                }
                .padding(16)
                .backgroundBasedOnTheme(colors: [.whity, .greenWhity])
            }
        }
    }

    private func onSubmit() {
        Task {
            isLoading = true
            defer { isLoading = false }

            do {
                try await UserService.updateMeetingPreferences(
                    useVideo: videoMeetingOn,
                    meetingGender: meetingGenderOn,
                    cost: selectedPrice,
                    freeSession: freeSessionAvailable
                )
                try await AuthenticationManager.shared.updateLocalProfile()
                isPresented = false
            } catch {
                print(error)
            }
        }
    }
}

struct MeetingPriceSelector: View {
    let prices = [0, 5, 10, 15]

    @Binding var selectedPrice: Int

    var body: some View {
        VStack(spacing: 16) {
            VStack(alignment: .leading, spacing: 8) {
                Text("السعر")
                    .font(.alexandria20)
                    .foregroundColor(.darkGray)

                LazyVGrid(columns: [GridItem(), GridItem()], spacing: 16) {
                    ForEach(prices, id: \.self) { price in
                        ScheduleTimePriceButton(
                            text: price == 0 ? "مجاناً" : "\(price)",
                            hasCurrencySymbol: price > 0,
                            isSelected: Binding(get: { return selectedPrice == price }, set: { _ in
                                selectedPrice = price
                            })
                        )
                    }
                }
            }

            HStack {
                Text("سعر آخر")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)

                Spacer()

                DefaultTextField(
                    placeholder: "مثال: 20",
                    text: Binding(get: { String(selectedPrice) }, set: { selectedPrice = Int($0) ?? 0 }),
                    keyboardType: .numberPad,
                    textFont: .alexandria12,
                    padding: 12
                )
            }
        }
    }
}
