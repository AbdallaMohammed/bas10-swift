import SwiftUI
import Combine

struct AboutTextEditor: View {
    @Binding var bio: String

    var body: some View {
        CustomTextEditor(
            text: $bio,
            label: "كلمات تعريفية تشويقية عنك",
            limit: 70
        )
    }
}
