import SwiftUI

struct OTPTextField: View {
    var numberOfFields: Int
    @Binding var otpValue: [String]
    var errorMessage: String = ""
    var width: CGFloat = 80
    var height: CGFloat = 80
    var spacing: CGFloat = 8
    var bgColor: Color = Color.gray.opacity(0.1)
    
    @FocusState private var fieldFocus: Int?
    @State var oldValue: String = ""
    
    var body: some View {
        HStack(spacing: spacing) {
            ForEach(0..<numberOfFields, id: \.self) { index in
                TextField("", text: $otpValue[index], onEditingChanged: { editing in
                    if editing {
                        oldValue = otpValue[index]
                    }
                })
                    .keyboardType(.numberPad)
                    .frame(width: width, height: height)
                    .background(bgColor)
                    .overlay(RoundedCorner(radius: 8, corners: .allCorners).stroke(errorMessage.isEmpty ? bgColor : .red, lineWidth: 1))
                    .multilineTextAlignment(.center)
                    .font(.alexandria22)
                    .fixedSize()
                    .focused($fieldFocus, equals: index)
                    .tag(index)
                    .onChange(of: otpValue[index]) { newValue in
                        if otpValue[index].count > 1 {
                            let currentValue = Array(otpValue[index])
                            
                            if !oldValue.isEmpty {
                                if currentValue[0] == Character(oldValue) {
                                    otpValue[index] = String(otpValue[index].suffix(1))
                                } else {
                                    otpValue[index] = String(otpValue[index].prefix(1))
                                }
                            }
                        }
                        
                        if !newValue.isEmpty {
                            if index == numberOfFields - 1 {
                                fieldFocus = nil
                            } else {
                                fieldFocus = (fieldFocus ?? 0) + 1
                            }
                        } else {
                            fieldFocus = (fieldFocus ?? 0) - 1
                        }
                    }
            }
        }
        .environment(\.layoutDirection, .leftToRight)
    }
}

#Preview {
    OTPTextField(numberOfFields: 4, otpValue: .constant(["", "", "", ""]))
}
