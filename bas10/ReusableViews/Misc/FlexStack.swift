import SwiftUI

@available(iOS 16.0, *)
struct FlexStack: Layout {
    public var verticalSpacing = 8.0
    public var horizontalSpacing = 8.0
    
    static var layoutProperties: LayoutProperties {
        var properties = LayoutProperties()
        properties.stackOrientation = .none
        return properties
    }
    
    struct CacheData {
        var matrix: [[Subviews.Element]] = [[]]
        var maxHeight: CGFloat = 0.0
    }
    
    func makeCache(subviews: Subviews) -> CacheData {
        return CacheData()
    }
    
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout CacheData) -> CGSize {
        let matrix = getMetrix(from: subviews, in: proposal)
        cache.matrix = matrix
        
        let maxHeight = matrix.reduce(0) { $0 + getMaxHeight(of: $1) + verticalSpacing } - verticalSpacing
        cache.maxHeight = maxHeight
        
        let width = proposal.width ?? .infinity
        return CGSize(width: width, height: maxHeight)
    }
    
    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout CacheData) {
        var pointer = CGPoint(x: bounds.minX, y: bounds.minY)
        for line in cache.matrix {
            for subview in line {
                subview.place(at: pointer, proposal: .unspecified)
                pointer.x += subview.sizeThatFits(.unspecified).width + horizontalSpacing
            }
            pointer.x = bounds.minX
            pointer.y += getMaxHeight(of: line) + verticalSpacing
        }
    }
    
    /// Calculate the matrix of subviews
    func getMetrix(from subviews: Subviews, in proposal: ProposedViewSize) -> [[Subviews.Element]] {
        var matrixBuffer: [[Subviews.Element]] = [[]]
        
        let maxLineWidth = (proposal.width ?? .infinity) - (horizontalSpacing * 2) // Adjust for padding
        var lineWidthBuffer = 0.0
        var outterIndexBuffer = 0
        var isFirstOfLine = false
        
        for (_, subview) in subviews.enumerated() {
            let subviewWidth = subview.sizeThatFits(.unspecified).width
            lineWidthBuffer += subviewWidth
            
            if isFirstOfLine && lineWidthBuffer >= maxLineWidth {
                outterIndexBuffer += 1
                matrixBuffer.append([subview])
                lineWidthBuffer = subviewWidth + horizontalSpacing
                isFirstOfLine = true
                continue
            }
            
            if lineWidthBuffer > maxLineWidth {
                outterIndexBuffer += 1
                lineWidthBuffer = subviewWidth + horizontalSpacing
                matrixBuffer.append([subview])
                isFirstOfLine = true
            } else {
                matrixBuffer[outterIndexBuffer].append(subview)
                lineWidthBuffer += horizontalSpacing
                isFirstOfLine = false
            }
        }
        
        return matrixBuffer
    }
    
    /// Calculate max height of subviews
    func getMaxHeight(of subviews: [Subviews.Element]) -> CGFloat {
        return subviews.reduce(0) { max($0, $1.sizeThatFits(.unspecified).height) }
    }
}
