import Foundation
import SwiftUI

class MainTabViewModel: ObservableObject {
    @Published var selectedTab: Tab = UserPreferences.shared.isCustomerTheme ? .home : .projects
    
    func setSelectedTab(_ tab: Tab) {
        self.selectedTab = tab
    }
}

enum Tab: CaseIterable {
    case home
    case search
    case projects
    case wallet
    case statistics
    case messages
    case available
    
    var title: String {
        switch self {
        case .home:
            return "الرئيسية"
        case .search:
            return "البحث"
        case .projects:
            return "بذوري"
        case .wallet:
            return "المحفظة"
        case .statistics:
            return "الإحصائيات"
        case .messages:
            return "الرسائل"
        case .available:
            return "بستن"
        }
    }
    
    var authorized: Bool {
        switch self {
        case .home:
            return false
        case .search:
            return false
        default:
            return true
        }
    }
    
    var routePath: String {
        switch self {
        case .home:
            return "/consultants"
        case .search:
            return "/search"
        case .projects:
            return "/projects"
        case .messages:
            return "/messages"
        case .wallet:
            return "/wallet"
        case .statistics:
            return "/statistics"
        default:
            return ":unkown"
        }
    }
    
    func icon(isActive: Bool, isCustomer: Bool = true) -> String {
        switch self {
        case .home:
            return isActive ? "icon_home_fill" : "icon_home"
        case .search:
            return isActive ? "icon_magnifying_glass_fill" : "icon_magnifying_glass"
        case .projects:
            return isActive ? (isCustomer ? "icon_plant_fill" : "icon_tree_fill") : (isCustomer ? "icon_plant" : "icon_tree")
        case .wallet:
            return isActive ? "icon_wallet_fill" : "icon_wallet"
        case .statistics:
            return isActive ? "icon_chart_bar_fill" : "icon_chart_bar"
        case .messages:
            return isActive ? "icon_chat_circle_dots_fill" : "icon_chat_circle_dots"
        case .available:
            return "icon_tree_rounded"
        }
    }
}
