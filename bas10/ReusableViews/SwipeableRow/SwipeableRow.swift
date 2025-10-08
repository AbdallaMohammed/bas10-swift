import SwiftUI

struct SwipeableRow<ItemView: View, ActionsView: View>: View {
    let itemView: () -> ItemView
    let actionsView: () -> ActionsView
    
    @State private var isEnding = false
    @State private var offset: CGFloat = 0
    
    @Environment(\.layoutDirection) private var layoutDirection
    
    var body: some View {
        HStack {
            itemView()
                .offset(x: offset)
                .gesture(
                    DragGesture()
                        .onChanged { value in
                            if value.translation.width > 0 {
                                offset = -1 * value.translation.width
                            }
                            
                            if isEnding && value.translation.width < 0 {
                                withAnimation {
                                    isEnding = false
                                    offset = 0
                                }
                            }
                        }
                        .onEnded { value in
                            if offset < -50 {
                                withAnimation {
                                    isEnding = true
                                    offset = -200
                                }
                            }
                        }
                )
            
            Spacer()
            
            if isEnding {
                actionsView()
            }
        }
    }
}
