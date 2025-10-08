import SwiftUI

struct OnboardingItem: Identifiable {
    var id: Int
    var title: String
    var content: String
    var image: String
}

struct OnboardingContainer: View {
    let onSkip: () -> Void
    
    let items: [OnboardingItem] = [
        OnboardingItem(
            id: 0,
            title: "استشر من تثق فيه ويفهمك!",
            content: "اختر من بين نخبة فريدة من المستشارين المتخصصين في مجالات متنوعة.",
            image: "Onboarding-1"
        ),
        OnboardingItem(
            id: 1,
            title: "اختر من البستانيّين المتصلين حاليًا أو لاحقاً أو غدًا أو بعده",
            content: "جلسة مدتها 10 دقائق، ويإمكانك مضاعفتها قبل وأثناء الجلسة.",
            image: "Onboarding-2"
        ),
        OnboardingItem(
            id: 2,
            title: "لحظات تفصلك عن مستشارك!",
            content: "جلسة مدتها 10 دقائق، ويإمكانك مضاعفتها قبل وأثناء الجلسةعند اقتراب موعد جلستك، الدخول إلى قاعة الانتظار، ثم بستن!",
            image: "Onboarding-3"
        ),
        OnboardingItem(
            id: 3,
            title: "الوقت بين يديك!",
            content: "جلستك تبدأ بـ 10 دقائق، قابلة للتمديد قبل وأثناء الجلسة.",
            image: "Onboarding-4"
        ),
        OnboardingItem(
            id: 4,
            title: "زهرتك تصنع الفرق",
            content: "قيم جلستك بالأزهار، وكن جزءًا من تطوير استشارات مثمرة!",
            image: "Onboarding-5"
        ),
        OnboardingItem(
            id: 5,
            title: "ادفع بشكل سهل وآمن.. وأحيانًا مجاني!",
            content: "خيارات مرنة وآمنة في الدفع مقابل جلساتك، وقد تجد بعضها مجانية بين الحين والآخر.",
            image: "Onboarding-6"
        ),
    ]
    
    @State private var currentIndex = 0
    
    var body: some View {
        VStack(spacing: 0) {
            logoContainer
            Spacer()
            
            GeometryReader { geometry in
                ZStack(alignment: .bottom) {
                    TabView(selection: $currentIndex) {
                        ForEach(items) { item in
                            ZStack(alignment: .bottom) {
                                Image(item.image)
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                                    .frame(width: geometry.size.width, height: geometry.size.height - 45)
                                    .ignoresSafeArea()
                                
                                VStack(spacing: 12) {
                                    Text(item.title)
                                        .font(.alexandria34)
                                        .foregroundColor(.darkGray)
                                        .multilineTextAlignment(.center)
                                    Text(item.content)
                                        .font(.alexandria14)
                                        .foregroundColor(.fromHexString("#48464A"))
                                        .multilineTextAlignment(.center)
                                }
                                .padding(.horizontal, 16)
                                .padding(.bottom, geometry.size.height * 0.17)
                            }
                            .tag(item.id)
                        }
                    }.tabViewStyle(PageTabViewStyle(indexDisplayMode: .never))
                    
                    VStack(spacing: 24) {
                        HStack(spacing: 6) {
                            ForEach(items) { item in
                                if item.id == currentIndex {
                                    Capsule()
                                        .fill(Color.mainPurple)
                                        .frame(width: 14, height: 6)
                                } else {
                                    Circle()
                                        .fill(Color.fromHexString("#48464A"))
                                        .frame(width: 6, height: 6)
                                }
                            }
                        }
                        
                        skipContainer
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 24)
                }
            }
        }
        .background(Color.whity)
    }
    
    private var logoContainer: some View {
        HStack {
            Image("icon_logo")
                .resizable()
                .frame(width: 55, height: 40)
            Spacer()
        }
        .padding(.horizontal, 16)
    }
    
    private var skipContainer: some View {
        CustomButton(
            text: "تخطي",
            action: onSkip,
            bgColor: .whity,
            strokeColor: .fromHexString("#938F94"),
            textColor: .mainPurple
        )
    }
}
