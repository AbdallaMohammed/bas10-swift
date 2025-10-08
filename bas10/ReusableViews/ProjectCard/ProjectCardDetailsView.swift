import SwiftUI

struct ProjectCardDetailsView: View {
    var project: Project
    var isDefaultDesign: Bool = false
    
    @StateObject var documentViewModel = DocumentViewModel()
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {            
            VStack(alignment: .leading, spacing: 6) {
                Text(project.name)
                    .font(.alexandria16)
                    .foregroundColor(!isDefaultDesign ? .white : colorBasedOnTheme())
                
                Text(project.description)
                    .font(.alexandria12)
                    .foregroundColor(!isDefaultDesign ? .white : .mainGray)
            }
            
            if documentViewModel.isLoading {
                ProgressView()
            } else {
                ProjectCardMedia(
                    media: documentViewModel.media,
                    isDefaultDesign: isDefaultDesign
                )
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .onAppear {
            Task {
                await documentViewModel.getProjectMedia(projectId: project.id)
            }
        }
    }
}
