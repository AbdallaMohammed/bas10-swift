import SwiftUI

struct SpecialityImageView: View {
    let speciality: Speciality
    let iconSize: CGFloat
    let isSelected: Bool
    @State private var uiImage: UIImage? = nil
    @State private var isLoading = true
    
    var body: some View {
        Group {
            if isLoading {
                ProgressView()
            } else if let uiImage = uiImage {
                Image(uiImage: uiImage)
                    .resizable()
                    .renderingMode(.template)
                    .frame(width: iconSize, height: iconSize)
            } else {
                Image(systemName: "photo")
                    .resizable()
                    .frame(width: iconSize, height: iconSize)
            }
        }
        .foregroundColor(isSelected ? colorBasedOnTheme(colors: [.mainPurple, .mainGreen]) : Color.mainGray)
        .onAppear {
            loadImage(from: speciality.media)
        }
    }

    func loadImage(from urlString: String) {
        guard let url = URL(string: urlString) else {
            isLoading = false
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    self.uiImage = image
                    self.isLoading = false
                }
            } else {
                DispatchQueue.main.async {
                    self.isLoading = false
                }
            }
        }.resume()
    }
}
