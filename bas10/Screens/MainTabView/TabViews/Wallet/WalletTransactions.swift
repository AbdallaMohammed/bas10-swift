import SwiftUI
import Pigeon

struct WalletTransactions: View {
    @StateObject var walletTransactions: Query<Void, DefaultResponse<[WalletTransaction]>> = PigeonNetworkManager.shared.createQuery(
        key: QueryKey(value: "wallet_transactions"),
        endpoint: {
            WalletEndpoints.transactions
        }
    )

    var body: some View {
        VStack(spacing: 16) {
            switch walletTransactions.state {
            case .idle, .loading:
                ProgressView()
            case .succeed(let response):
                LoopOrEmptyView(
                    items: response.data,
                    loopView: { item, _ in
                        WalletTransactionItem(item: item)
                    },
                    emptyView: {
                        emptyBody
                    }
                )
            case .failed:
                Text("تعذر جلب سجل عملياتك الأخيرة ... :(")
                    .font(.alexandria14)
                    .foregroundColor(.darkGray)
                    .multilineTextAlignment(.center)
            }
        }.onAppear {
            walletTransactions.refetch(request: ())
        }
    }

    var emptyBody: some View {
        CenterInScrollView {
            VStack(spacing: 8) {
                Text("ليس لديك أي تحويلات حتى الآن")
                    .foregroundColor(.darkGray)
                    .font(.alexandria14)
                    .multilineTextAlignment(.center)

                Text("ابدأ بإضافة أموال إلى محفظتك لتتمكن من حجز الجلسات مع البستانين")
                    .foregroundColor(.mainGray)
                    .font(.alexandria12)
                    .multilineTextAlignment(.center)
            }
        }
    }
}
