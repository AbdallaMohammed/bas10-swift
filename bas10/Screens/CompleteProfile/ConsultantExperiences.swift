import SwiftUI

struct ConsultantExperiences: View {
    @Binding var experiences: [ExperienceInput]
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("الخبرات")
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                        .frame(alignment: .leading)
                    
                    ForEach(experiences.indices, id: \.self) { index in
                        DefaultTextField(
                            placeholder: "المسمي الوظيفي",
                            text: $experiences[index].job_title,
                            keyboardType: .default
                        )
                        
                        DefaultTextField(
                            placeholder: "الجهة",
                            text: $experiences[index].issuer,
                            keyboardType: .default
                        )
                        
                        DefaultTextField(
                            placeholder: "عدد السنوات",
                            text: $experiences[index].year,
                            keyboardType: .default
                        )
                        
                        if index != 0 {
                            Button(action: {
                                experiences.remove(at: index)
                            }, label: {
                                HStack(spacing: 8) {
                                    Image("icon_minus")
                                        .resizable()
                                        .frame(width: 18, height: 18)
                                        .foregroundColor(.mainRed)
                                    
                                    Text("حذف الخبرة")
                                        .font(.alexandria14)
                                        .foregroundColor(.mainRed)
                                }
                            })
                            .frame(maxWidth: .infinity, alignment: .trailing)
                        }
                        
                        if index != experiences.count - 1 {
                            Divider()
                        }
                    }
                }
                
                Button(action: {
                    let newExpertience = ExperienceInput(job_title: "", issuer: "", year: "")
                    experiences.append(newExpertience)
                }, label: {
                    HStack(spacing: 8) {
                        Image("icon_plus")
                            .resizable()
                            .frame(width: 18, height: 18)
                            .foregroundColor(.darkGray)
                        
                        Text("إضافة خبرة")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                    .padding(.vertical, 12)
                })
            }
        }
    }
}
