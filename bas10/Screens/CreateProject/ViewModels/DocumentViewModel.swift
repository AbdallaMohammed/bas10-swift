import Foundation
import SwiftUI

@MainActor
class DocumentViewModel : ObservableObject {
    @Published var isLoading: Bool = false
    @Published var tokens: [String] = []
    @Published var media: [Media] = []
    
    public func uploadFile(fileURL: URL, collection: String = "default") async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await MediaService.upload(fileURL: fileURL, collection: collection)
            tokens.append(res.token)
            media.append(res.data[0])
        } catch {
            print(error)
        }
    }
    
    public func uploadFile(uiImage: UIImage, collection: String = "default") async {
        if let fileUrl = saveImageToTemporaryDirectory(image: uiImage) {
            await uploadFile(fileURL: fileUrl, collection: collection)
        }
    }
    
    public func getProjectMedia(projectId: Int) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            let res = try await MediaService.listMedia(projectId: projectId)
            media = res.data
        } catch {
            print(error)
        }
    }
    
    public func forgetUploaded() {
        tokens = []
        media = []
    }
    
    private func saveImageToTemporaryDirectory(image: UIImage) -> URL? {
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileName = UUID().uuidString + ".jpg"
        let fileURL = tempDirectory.appendingPathComponent(fileName)

        if let data = image.jpegData(compressionQuality: 0.8) {
            do {
                try data.write(to: fileURL)
                return fileURL
            } catch {
                print("Error saving image: \(error)")
            }
        }
        return nil
    }
}
