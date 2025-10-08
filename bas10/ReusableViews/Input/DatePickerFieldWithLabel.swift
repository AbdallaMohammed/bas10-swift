import SwiftUI

struct DatePickerFieldWithLabel: View {
    var label: String
    var placeholder: String
    @Binding var date: Date
    var keyboardType: UIKeyboardType = .default
    
    var spacing: CGFloat = 8
    var textFont: Font = .alexandria14
    var textColor: Color = .mainGray
    var paddingEdges: Edge.Set = [.leading, .vertical]
    var padding: CGFloat = 22
    var radius: CGFloat = 18
    
    @State private var viewId: String = UUID().uuidString
    @FocusState private var isActive

    var body: some View {
        VStack(alignment: .leading, spacing: spacing) {
            Text(label)
                .font(.alexandria14)
                .foregroundStyle(Color.darkGray)
            
            TextField(viewId, text: .constant(date.useFormatter(dateFormat: "Y-MM-d", locale: "en")))
                .keyboardType(keyboardType)
                .focused($isActive)
                .font(textFont)
                .foregroundColor(textColor)
                .padding(paddingEdges, padding)
                .background(colorBasedOnTheme(colors: [.lightPurple, .lightGreen]))
                .cornerRadius(radius)
                .toolbar {
                    if isActive {
                        ToolbarItem(placement: .keyboard) {
                            Button("تأكيد") {
                                isActive = false
                            }
                            .tint(Color.primary)
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        }
                    }
                }
                .overlay {
                    AddInputViewToTextField(id: viewId) {
                        DatePicker("", selection: $date, in: ...Date(), displayedComponents: [.date])
                            .labelsHidden()
                            .datePickerStyle(.wheel)
                    }
                    .onTapGesture {
                        isActive = true
                    }
                }
        }
    }
}

#Preview {
    DatePickerFieldWithLabel(label: "Label", placeholder: "Placeholder", date: .constant(Date()))
}
