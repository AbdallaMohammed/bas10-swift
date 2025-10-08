import SwiftUI

struct ScheduleTimePriceButton: View {
    let text: String
    var hasCurrencySymbol: Bool = false
    @Binding var isSelected: Bool
    
    var body: some View {
        Button(action: {
            isSelected.toggle()
        }, label: {
            if hasCurrencySymbol {
                styledPrice(text, numberFont: .alexandria16, symbolSize: 16, color: isSelected ? .white : .darkGray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 26)
                    .background(isSelected ? Color.mainGreen : Color.lightGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                Text(text)
                    .font(.alexandria16)
                    .foregroundColor(isSelected ? .white : .darkGray)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 26)
                    .background(isSelected ? Color.mainGreen : Color.lightGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            }
        })
    }
}
