import SwiftUI

struct CreateCategoryBottomSheet: View {
    let specialities: [Speciality]
    
    @Binding var isPresented: Bool
    
    @State private var name: String = ""
    @State private var selectedSpeciality: Int = 0
    
    @ObservedObject private var categoryViewModel = CategoryViewModel()
    
    var onFinished: ((Int) -> Void)?
    
    var body: some View {
        BaseSheetView(title: "إضافة تخصص") {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("إختيار المجال")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                    
                    Picker("", selection: $selectedSpeciality) {
                        ForEach(specialities) { speciality in
                            Text(speciality.text)
                        }
                    }
                    .labelsHidden()
                    .pickerStyle(.wheel)
                }
                .padding(.horizontal, 16)
                
                TextFieldWithLabel(
                    label: "اسم التخصص",
                    placeholder: "أدخل اسم التخصص",
                    text: $name,
                    keyboardType: .default
                )
                .padding(.horizontal, 16)
                
                Spacer()
                
                VStack {
                    CustomButton(
                        text: "حفظ",
                        action: onSubmit,
                        disabled: selectedSpeciality == 0 || name.isEmpty,
                        isLoading: categoryViewModel.isLoading
                    )
                }
                .padding(16)
                .background(Color.greenWhity)
            }
        }
        .onAppear {
            selectedSpeciality = specialities.first?.id ?? 0
        }
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func onSubmit() {
        Task {
            let categoryId = await categoryViewModel.createCategory(name: name, specialityId: selectedSpeciality)
            onFinished?(categoryId)
            onClose()
        }
    }
}
