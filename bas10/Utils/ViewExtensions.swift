import Foundation
import SwiftUI
import PhotosUI
import PhotosPicker

extension View {
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
    
    @ViewBuilder
    func ifLet<Content: View, T>(_ optional: T?, content: (Self, T) -> Content) -> some View {
        switch optional {
        case .some(let value):
            content(self, value)
        default:
            self
        }
    }
    
    func backgroundBasedOnType(_ type: String, colors: Array<Color> = [.mainPurple, .mainGreen]) -> some View {
        self.background(colorBasedOnType(type, colors: colors))
    }
    
    func backgroundBasedOnTheme(colors: Array<Color> = [.mainPurple, .mainGreen]) -> some View {
        self.backgroundBasedOnType(UserPreferences.shared.getTheme(), colors: colors)
    }
    
    func foregroundColorBasedOnType(_ type: String, colors: Array<Color> = [.mainPurple, .mainGreen]) -> some View {
        self.foregroundColor(colorBasedOnType(type, colors: colors))
    }
    
    func foregroundColorBasedOnTheme(colors: Array<Color> = [.mainPurple, .mainGreen]) -> some View {
        self.foregroundColorBasedOnType(UserPreferences.shared.getTheme(), colors: colors)
    }
    
    func withNavigationHeader<Content: View, BodyContent: View>(
        text: String? = nil,
        items: @escaping () -> Content = { EmptyView() },
        showItems: Bool = false,
        itemsCenter: Bool = false,
        itemsSpacer: Bool = true,
        backButtonEnabled: Bool = true,
        onDismiss: @escaping () -> Void = {},
        defaultDismiss: Bool = true,
        bgColor: Color? = nil,
        content: @escaping () -> BodyContent = { EmptyView() }
    ) -> some View {
        VStack(spacing: 0) {
            NavigationHeader(
                text: text,
                items: items,
                showItems: showItems,
                itemsCenter: itemsCenter,
                itemsSpacer: itemsSpacer,
                backButtonEnabled: backButtonEnabled,
                onDismiss: onDismiss,
                defaultDismiss: defaultDismiss,
                bgColor: bgColor,
                content: content
            )
            self
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
    }
    
    func transparentScrolling() -> some View {
        if #available(iOS 16.0, *) {
            return scrollContentBackground(.hidden)
        } else {
            return onAppear {
                UITextView.appearance().backgroundColor = .clear
            }
        }
    }
    
    func endTextEditing() {
        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
    
    func adjustVideoFrame(to width: CGFloat, ratio: CGFloat = 0.5) -> some View {
        aspectRatio(ratio, contentMode: .fill)
            .frame(width: width)
            .clipped()
    }
    
    func navigationTransition() -> some View {
        modifier(NavigationTransition())
    }
    
    func photosPickerSimple(
        isPresented: Binding<Bool>,
        configuration: PHPickerConfiguration = .init(),
        onDismiss: (([UIImage]) -> Void)? = nil
    ) -> some View {
        photosPicker(
            isPresented: isPresented,
            configuration: configuration,
            onDismiss: { results in
                var images: [UIImage] = []
                let dispatchGroup = DispatchGroup()
                
                for result in results {
                    let provider = result.itemProvider
                    if provider.canLoadObject(ofClass: UIImage.self) {
                        dispatchGroup.enter()
                        provider.loadObject(ofClass: UIImage.self) { object, error in
                            defer { dispatchGroup.leave() }
                            if let image = object as? UIImage {
                                images.append(image)
                            }
                        }
                    }
                }
                
                dispatchGroup.notify(queue: .main) {
                    onDismiss?(images)
                }
            }
        )
    }
    
    func styledPrice(
        _ price: String,
        numberFont: Font = .alexandria16,
        symbolSize: CGFloat = 16,
        color: Color = .darkGray
    ) -> some View {
        StyledPriceText(
            price: price,
            numberFont: numberFont,
            symbolSize: symbolSize,
            color: color
        )
    }
}

extension UIView {
    func allSubViews<T: UIView>(type: T.Type) -> [T] {
        var resultViews = subviews.compactMap({ $0 as? T })
        for view in subviews {
            resultViews.append(contentsOf: view.allSubViews(type: type))
        }
        return resultViews
    }
}
