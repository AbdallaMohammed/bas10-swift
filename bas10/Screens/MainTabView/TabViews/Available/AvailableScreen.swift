import SwiftUI
import AutoResizingSheet

struct AvailableScreen: View {
    let authenticationManager: AuthenticationManager

    @StateObject var scheduleViewModel = ScheduleViewModel()

    @Binding var isPresented: Bool
    @Binding var isSuccessSheetPresented: Bool

    @State private var isOn: Bool = false

    @State private var isScheduleSheetPresented: Bool = false
    @State private var isMeetingSettingsSheetPresented: Bool = false

    @State private var selectedHours = 0
    @State private var selectedMinutes = 1

    var body: some View {
        BaseSheetView(title: "بستن الآن", items: {
            Button(action: onGearClick, label: {
                Image("icon_gear_six_fill")
                    .resizable()
                    .frame(width: 24, height: 24)
                    .foregroundColorBasedOnTheme()
            })
        }) {
            VStack {
                VStack {
                    HStack {
                        Text("متاح الآن")
                            .font(.alexandria20)
                            .foregroundColor(.darkGray)
                        Spacer()
                        Toggle("", isOn: $isOn)
                            .labelsHidden()
                            .tint(Color.mainGreen)
                    }

                    ZStack {
                        HStack {
                            Picker("Hours", selection: $selectedHours) {
                                ForEach(0..<12, id: \.self) { hour in
                                    Text("\(hour) ساعة")
                                        .font(.alexandria14)
                                        .foregroundColor(.mainGreen)
                                        .tag(hour)
                                }
                            }
                            .pickerStyle(.wheel)
                            .disabled(!isOn)
                            .frame(maxWidth: 100)

                            Text(":")
                                .font(.largeTitle)
                                .padding(.horizontal)
                                .foregroundColor(.mainGreen)

                            Picker("Minutes", selection: $selectedMinutes) {
                                ForEach(1..<60, id: \.self) { minute in
                                    Text("\(minute) دقيقة")
                                        .font(.alexandria14)
                                        .foregroundColor(.mainGreen)
                                        .tag(minute)
                                }
                            }
                            .pickerStyle(.wheel)
                            .disabled(!isOn)
                            .frame(maxWidth: 100)
                        }

                        if !isOn {
                            Color.gray.opacity(0.1)
                                .ignoresSafeArea()
                                .clipShape(RoundedRectangle(cornerRadius: 8))
                        }
                    }

                    if isOn {
                        Text("الآن - \(calculateEndTime())")
                            .font(.alexandria14)
                            .foregroundColor(.mainPurple)
                    }
                }
                .padding(.horizontal, 16)

                Spacer()

                HStack(spacing: 8) {
                    CustomButton(
                        text: "تأكيد",
                        action: onSubmitForm,
                        disabled: !isOn && authenticationManager.onlineMinutes == 0,
                        isLoading: scheduleViewModel.isLoading
                    )

                    CustomOutlineButton(
                        text: "جدولة",
                        action: {
                            isScheduleSheetPresented.toggle()
                        }
                    )
                }
                .padding(16)
                .background(Color.greenWhity)
            }
            .sheet(isPresented: $isScheduleSheetPresented) {
                ScheduleBottomSheet(isPresented: $isScheduleSheetPresented)
            }
            .autoResizingSheet(isPresented: $isMeetingSettingsSheetPresented) {
                MeetingSettingsBottomSheet(isPresented: $isMeetingSettingsSheetPresented)
            }
            .onAppear {
                let totalMinutes = authenticationManager.onlineMinutes
                if totalMinutes > 0 {
                    isOn = true
                    selectedHours = totalMinutes / 60
                    selectedMinutes = totalMinutes % 60
                }
            }
        }
    }

    private func onGearClick() {
        isMeetingSettingsSheetPresented = true
    }

    private func calculateEndTime() -> String {
        let calendar = Calendar.current
        let currentDate = Date()

        var dateComponents = DateComponents()
        dateComponents.hour = selectedHours
        dateComponents.minute = selectedMinutes

        if let newDate = calendar.date(byAdding: dateComponents, to: currentDate) {
            let dateFormatter = DateFormatter()
            dateFormatter.timeStyle = .short
            return dateFormatter.string(from: newDate)
        } else {
            return "Error calculating time"
        }
    }

    private func onSubmitForm() {
        if isOn {
            let onlineMinutes = selectedHours * 60 + selectedMinutes

            Task {
                await scheduleViewModel.markAsOnline(onlineMinutes: onlineMinutes)
            }

            AuthenticationManager.shared.setOnlineMinutes(onlineMinutes)

            isSuccessSheetPresented = true
        } else {
            Task {
                await scheduleViewModel.markAsOffline()
            }

            AuthenticationManager.shared.setOnlineMinutes(0)
        }

        isPresented = false
    }
}

struct AvailableSuccessSheet: View {
    let authenticationManager: AuthenticationManager
    @Binding var isPresented: Bool

    @State private var isShareSheetPresented: Bool = false

    var body: some View {
        BaseSheetView(title: "") {
            VStack(spacing: 16) {
                Image("icon_check_large")
                    .resizable()
                    .frame(width: 80, height: 80)
                    .foregroundColor(.mainGreen)

                VStack(spacing: 8) {
                    Text("انت متاح الآن!")
                        .font(.alexandria16)
                        .foregroundColor(.darkGray)

                    Text("استعد لاستقبال البذور")
                        .font(.alexandria14)
                        .foregroundColor(.mainGray)
                }

                Spacer()

                HStack(spacing: 28) {
                    CustomButton(
                        text: "شارك الآخرين",
                        action: { isShareSheetPresented = true }
                    )

                    CustomOutlineButton(text: "تم", action: { isPresented = false })
                }
                .padding(16)
                .background(Color.whity)
            }
        }
        .autoResizingSheet(isPresented: $isShareSheetPresented, content: {
            ShareBottomSheet(
                consultantSlug: authenticationManager.user?.slug ?? "",
                consultantAvatar: authenticationManager.user?.avatar ?? "",
                consultantName: authenticationManager.user?.name ?? "",
                isPresented: $isShareSheetPresented
            )
        })
    }
}
