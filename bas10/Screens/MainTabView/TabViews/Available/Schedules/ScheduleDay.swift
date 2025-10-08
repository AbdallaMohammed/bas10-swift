import SwiftUI

struct ScheduleDay: View {
    var dayKey: String

    @Binding var schedules: [ScheduleInput]
    @Binding var isRepeatingOn: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 18) {
            HStack {
                Text("\(Constants.weekdays[dayKey] ?? "")")
                    .font(.alexandria16)
                    .foregroundColor(.darkGray)
                Spacer()
                HStack(spacing: 12) {
                    Text("تكرار إسبوعي")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                    
                    Toggle("", isOn: $isRepeatingOn)
                        .labelsHidden()
                        .tint(Color.mainGreen)
                }
            }
            
            VStack(alignment: .leading, spacing: 8) {
                Button(action: addNewScheduleItem, label: {
                    Image("icon_plus_circle")
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundColor(.fromHexString("#808080"))
                })
                
                ForEach(schedules.indices, id: \.self) { index in
                    ScheduleItem(
                        isFirst: index == 0,
                        fromTime: $schedules[index].from_time,
                        toTime: $schedules[index].to_time,
                        onNew: {
                            addNewScheduleItem()
                        },
                        onDelete: {
                            if schedules.indices.contains(index) {
                                schedules.remove(at: index)
                            }
                        }
                    )
                }
            }
        }
        .onAppear {
            if schedules.isEmpty {
                addNewScheduleItem()
            }
        }
    }
    
    private func addNewScheduleItem() {
        schedules.append(
            ScheduleInput(
                day_name: dayKey,
                from_time: Date(),
                to_time: Date(),
                is_repeat: false
            )
        )
    }
}
