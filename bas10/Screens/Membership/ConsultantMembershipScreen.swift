import SwiftUI

struct ConsultantMembershipScreen: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 16) {
                MembershipFeatureItem(text: "استقبال حتى 3 جلسات أسبوعيًا.", included: true)
                MembershipFeatureItem(text: "كل الاحصائيات.", included: false)
                MembershipFeatureItem(text: "استقبال حتى 10 جلسات أسبوعيًا.", included: false)
                MembershipFeatureItem(text: "استقبال جلسات غير محدودة.", included: false)
            }
            
            VStack(spacing: 24) {
                MembershipPlanItem(
                    icon: "icon_user_check_fill",
                    title: "العضوية الأساسية",
                    price: "مجاناً",
                    free: true,
                    isSelected: .constant(true)
                )
                
                MembershipPlanItem(
                    icon: "icon_crown_simple_fill",
                    title: "العضوية المتوسطة",
                    price: "\(String(50))",
                    isSelected: .constant(false)
                )
                
                MembershipPlanItem(
                    icon: "icon_star_medal_green_fill",
                    title: "العضوية المميزة",
                    price: "\(String(150))",
                    isSelected: .constant(false)
                )
            }
        }
    }
}

#Preview {
    ConsultantMembershipScreen()
}
