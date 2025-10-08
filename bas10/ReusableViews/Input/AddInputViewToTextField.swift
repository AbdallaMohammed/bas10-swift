import Foundation
import SwiftUI

struct AddInputViewToTextField<Content: View>: UIViewRepresentable {
    var id: String
    
    @ViewBuilder var content: Content
    
    func makeUIView(context: Context) -> some UIView {
        let view = UIView()
        view.backgroundColor = .clear
        DispatchQueue.main.async {
            if let window = view.window, let textField = window.allSubViews(type: UITextField.self).first(where: { $0.placeholder == id }) {
                textField.tintColor = .clear
                
                let hostView = UIHostingController(rootView: content).view!
                hostView.backgroundColor = .clear
                hostView.frame.size = hostView.intrinsicContentSize
                
                textField.inputView = hostView
                textField.reloadInputViews()
            }
        }
        return view
    }
    
    func updateUIView(_ uiView: UIViewType, context: Context) {}
}
