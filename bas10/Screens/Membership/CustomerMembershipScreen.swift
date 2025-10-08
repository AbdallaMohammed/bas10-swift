import SwiftUI

struct CustomerMembershipScreen: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            VStack(alignment: .leading, spacing: 16) {
                MembershipFeatureItem(text: "جلسة واحدة يوميًا.", included: true)
                MembershipFeatureItem(text: "تواصل تمهيدي قبل الجلسة.", included: true)
                MembershipFeatureItem(text: "تواصل إضافي لمدة 24 ساعة.", included: false)
                MembershipFeatureItem(text: "جلسات غير محدودة.", included: false)
                MembershipFeatureItem(text: "وصول للخبراء المميزين.", included: false)
                MembershipFeatureItem(text: "امكانية تسجيل الجلسة.", included: false)
            }
            
            VStack(spacing: 24) {
                MembershipPlanItem(
                    icon: "icon_user_check_fill",
                    title: "العضوية الأساسية",
                    price: "مجاناً",
                    isSelected: .constant(true)
                )
                
                MembershipPlanItem(
                    icon: "icon_star_medal_fill",
                    title: "العضوية المميزة",
                    price: "\(String(30))",
                    isSelected: .constant(false)
                )
            }
        }
    }
}

#Preview {
    CustomerMembershipScreen()
}
