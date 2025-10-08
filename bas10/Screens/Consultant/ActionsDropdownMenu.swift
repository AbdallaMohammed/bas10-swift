import SwiftUI

struct ActionsDropdownMenu: View {
    @Binding var isDropdownPresented: Bool
    
    @Binding var isReportSheetPresented: Bool
    @Binding var isShareSheetPresented: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Button(
                action: {
                    isShareSheetPresented.toggle()
                    isDropdownPresented.toggle()
                },
                label: {
                    HStack(spacing: 8) {
                        Image("icon_export")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.darkGray)
                        
                        Text("شارك البستاني")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                }
            )
            
            Button(
                action: {
                    isReportSheetPresented.toggle()
                    isDropdownPresented.toggle()
                },
                label: {
                    HStack(spacing: 8) {
                        Image("icon_flag_banner")
                            .resizable()
                            .frame(width: 20, height: 20)
                            .foregroundColor(.darkGray)
                        
                        Text("إبلغ عن البستاني")
                            .font(.alexandria14)
                            .foregroundColor(.darkGray)
                    }
                }
            )
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 16)
        .background(.white)
        .clipShape(RoundedCorner(radius: 8, corners: .allCorners))
        .shadow(color: .fromHexString("#eeeeee"), radius: 4, y: 4)
    }
}
