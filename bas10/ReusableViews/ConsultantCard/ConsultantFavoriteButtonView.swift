import SwiftUI

struct ConsultantFavoriteButtonView: View {
    @ObservedObject private var favoriteViewModel = FavoriteViewModel()
    
    var consultantId: Int
    @State var isFavorited: Bool = false
    @State var favoritersCount: Int = 0
    var spacing: CGFloat = 2
    var iconSize: CGFloat = 16
    var activeColor: Color = .mainPurple
    var inactiveColor: Color = .mainPurple
    var showText: Bool = true
    
    var button: some View {
        Button(action: toggleFavorite, label: {
            Image(isFavorited ? "icon_heart_fill" : "icon_heart")
                .resizable()
                .frame(width: iconSize, height: iconSize)
                .foregroundColor(isFavorited ? activeColor : inactiveColor)
        })
    }
    
    var body: some View {
        if showText {
            VStack(spacing: spacing) {
                button
                
                Text(String(favoritersCount))
                    .font(.alexandria8)
                    .foregroundColor(.darkGray)
            }
        } else {
            button
        }
    }
    
    private func toggleFavorite() {
        Task {
            favoritersCount += isFavorited ? -1 : 1
            isFavorited.toggle()
            
            try await favoriteViewModel.toggleFavorite(consultantId: consultantId)
        }
    }
}

#Preview {
    ConsultantFavoriteButtonView(consultantId: 0, isFavorited: false, favoritersCount: 5)
}
