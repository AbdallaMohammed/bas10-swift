import SwiftUI
import AutoResizingSheet

struct ScheduleDayTimeInput: View {
    let label: String
    
    @Binding var time: Date
    
    @State private var isSheetPresented: Bool = false
    
    var body: some View {
        Button(action: {
            isSheetPresented.toggle()
        }, label: {
            HStack(spacing: 16) {
                Text(label)
                    .font(.alexandria12)
                    .foregroundColor(.darkGray)
                
                Text(time.useFormatter(dateFormat: "hh:mm a", locale: "ar"))
                    .font(.alexandria14)
                    .foregroundColor(.mainGreen)
            }
            .padding(.vertical, 18)
            .padding(.horizontal, 24)
            .background(Color.lightGreen)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .frame(maxWidth: .infinity)
        })
        .autoResizingSheet(isPresented: $isSheetPresented) {
            BaseSheetView(title: "تحديد الموعد") {
                VStack(spacing: 16) {
                    DatePicker(
                        "",
                        selection: $time,
                        displayedComponents: .hourAndMinute
                    )
                    .datePickerStyle(WheelDatePickerStyle())
                    
                    CustomButton(
                        text: "تأكيد",
                        action: onClose
                    )
                }
                .padding([.horizontal, .bottom], 16)
            }
        }
    }
    
    private func onClose() {
        isSheetPresented = false
    }
}
