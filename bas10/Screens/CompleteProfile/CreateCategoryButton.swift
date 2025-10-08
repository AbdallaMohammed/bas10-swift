import SwiftUI
import AutoResizingSheet

struct CreateCategoryButton: View {
    let specialities: [Speciality]
    
    @State private var isCreateCategorySheetPresented: Bool = false
    
    var onCreateNew: ((Int) -> Void)?
    
    var body: some View {
        VStack {
            Button(action: {
                isCreateCategorySheetPresented.toggle()
            }, label: {
                HStack(alignment: .center, spacing: 4) {
                    Image("icon_plus")
                        .resizable()
                        .frame(width: 18, height: 18)
                        .foregroundColor(.darkGray)
                    
                    Text("إضافة تخصص")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
            })
        }
        .autoResizingSheet(isPresented: $isCreateCategorySheetPresented) {
            CreateCategoryBottomSheet(
                specialities: specialities,
                isPresented: $isCreateCategorySheetPresented,
                onFinished: onCreateNew
            )
        }
    }
}
