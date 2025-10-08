import SwiftUI
import Combine
import MobileCoreServices
import AutoResizingSheet

struct ProjectDetailsBottomSheet: View {
    @ObservedObject private var documentViewModel = DocumentViewModel()
    @ObservedObject private var projectViewModel = ProjectViewModel()
    @ObservedObject private var categoryViewModel = CategoryViewModel()
    @ObservedObject private var walletViewModel = WalletViewModel()
    
    @Binding var isPresented: Bool
    
    let consultantId: Int
    let consultantName: String
    let specialities: [Speciality]
    let hasVideoOption: Bool
    
    let date: Date
    let selectedTime: String

    @State var startAt: Date = .now
    @State var endAt: Date = .now
    
    @Binding var duration: Double
    let cost: Double
    let freeSession: Bool
    
    let onFinish: (Project, Date, Date) -> Void
    
    @State private var projectName: String = ""
    @State private var projectDescription: String = ""
    @State private var isVideoType: Bool = true
    
    @State private var selectedSpeciality: Int = 0
    @State private var selectedCategories: [Int] = []
    
    @State private var isAudioRecorderPresented: Bool = false
    @State private var isDocumentPickerPresented: Bool = false
    
    @State var showBillPayUrl: Bool = false
    
    var body: some View {
        BaseSheetView(title: "تأكيد البذرة") {
            VStack(spacing: 0) {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        detailsContainer
                        formInputs
                        toolsContainer
                        
                        ProjectCardMedia(media: documentViewModel.media)
                    }
                    .padding(.horizontal, 16)
                }
                
                Spacer()
                
                HStack(spacing: 28) {
                    CustomButton(
                        text: "تأكيد",
                        action: onSubmit,
                        disabled: (
                            documentViewModel.isLoading
                            || projectName == ""
                            || projectDescription == ""
                            || selectedCategories.isEmpty
                            || selectedSpeciality == 0
                        ),
                        isLoading: projectViewModel.isLoading
                    )
                    
                    Button("رجوع", action: onClose)
                        .font(.alexandria14)
                        .foregroundColor(.darkGray)
                }
                .padding(16)
                .background(Color.whity)
            }
        }
        .alert(isPresented: $projectViewModel.showAlert) {
            Alert(
                title: Text("تحذير!"),
                message: Text("حدث خطأ غير متوقع!"),
                dismissButton: .default(Text("موافق"))
            )
        }
        .sheet(isPresented: $isDocumentPickerPresented) {
            DocumentPicker { url in
                Task {
                    await uploadFile(url)
                }
            }
        }
        .autoResizingSheet(isPresented: $isAudioRecorderPresented) {
            AudioRecorderBottomSheet(isPresented: $isAudioRecorderPresented) { url in
                Task {
                    await uploadFile(url)
                }
            }
        }
        .onAppear {
            startAt = "\(date.useFormatter(dateFormat: "Y-MM-d", locale: "en")) \(selectedTime)".timeStringToDate("Y-MM-d h:mm a") ?? Date()
            endAt = "\(date.useFormatter(dateFormat: "Y-MM-d", locale: "en")) \(selectedTime)".timeStringToDate("Y-MM-d h:mm a")?.addingTimeInterval(TimeInterval(duration * 60)) ?? Date().addingTimeInterval(TimeInterval(duration * 60))
            
//            if specialities.count == 1, let firstSpeciality = specialities.first {
//                selectedSpeciality = firstSpeciality.id
//            }
        }
        .onChange(of: selectedSpeciality) { _ in
            Task {
                await categoryViewModel.fetchCategories(
                    specialities: Array(arrayLiteral: selectedSpeciality),
                    consultantId: consultantId
                )
            }
        }
        .onChange(of: walletViewModel.billId) { _ in
            showBillPayUrl = true
        }
        .fullScreenCover(isPresented: $showBillPayUrl, content: {
            WebView(
                url: URL(string: walletViewModel.getPaymentUrl(projectId: projectViewModel.item?.id))!,
                onRedirect: { url in
                    if url.absoluteString == walletViewModel.getPaymentDoneUrl() {
                        onPaymentDone()
                    } else if url.absoluteString == walletViewModel.getPaymentCancelUrl() {
                        onPaymentCancel()
                    }
                }
            ).withNavigationHeader(onDismiss: {
                showBillPayUrl = false
            }, defaultDismiss: false)
        })
    }
    
    private var detailsContainer: some View {
        VStack(spacing: 16) {
            ProjectDetailsItem(
                title: "مع",
                content: consultantName
            )
            ProjectDetailsItem(
                title: "التاريخ",
                content: date.useFormatter(dateFormat: "yyyy-MM-dd")
            )
            ProjectDetailsItem(
                title: "الوقت",
                content: "\(startAt.useFormatter(dateFormat: "h:mm a")) - \(endAt.useFormatter(dateFormat: "h:mm a"))"
            )
            ProjectDetailsItem(
                title: "التكلفة",
                content: !freeSession ? "\(String(duration * (cost / 10)))" : "مجاناً",
                hasCurrencySymbol: !freeSession
            )
        }
        .padding(16)
        .background(Color.whity)
        .clipShape(RoundedCorner(radius: 16, corners: .allCorners))
    }
    
    private var formInputs: some View {
        Group {
            ProjectDetailsMeetingType(
                isVideoType: $isVideoType,
                hasVideoOption: hasVideoOption
            )
            
            ProjectDetailsSpecialities(
                specialities: specialities,
                selectedSpeciality: $selectedSpeciality
            )
            
            ProjectDetailsCategories(
                categories: categoryViewModel.items,
                selectedCategories: $selectedCategories
            )
            
            TextFieldWithLabel(
                label: "عنوان بذرتك",
                placeholder: "إشكالية في تحديد نسبة الشراكة",
                text: $projectName,
                textLimit: 150,
                radius: 24
            )
            
            CustomTextEditor(
                text: $projectDescription,
                label: "وصف بذرتك",
                limit: 300
            )
        }
    }
    
    private var toolsContainer: some View {
        HStack(alignment: .center, spacing: 16) {
            Button(action: {
                    isDocumentPickerPresented.toggle()
            }, label: {
                if documentViewModel.isLoading {
                    ProgressView()
                        .frame(width: 22, height: 22)
                } else {
                    Image("icon_paperclip")
                        .resizable()
                        .frame(width: 22, height: 22)
                        .foregroundColor(Color.darkGray)
                }
            })

            Button(action: {
                isAudioRecorderPresented.toggle()
            }, label: {
                if documentViewModel.isLoading {
                    ProgressView()
                        .frame(width: 22, height: 22)
                } else {
                    Image("icon_microphone")
                        .resizable()
                        .frame(width: 22, height: 22)
                        .foregroundColor(Color.darkGray)
                }
            })
        }
    }
    
    private func onClose() {
        isPresented = false
    }
    
    private func uploadFile(_ url: URL?) async -> Void {
        guard let fileURL = url else { return }
        isDocumentPickerPresented = false
        await documentViewModel.uploadFile(fileURL: fileURL, collection: "attachments")
    }
    
    private func onSubmit() {
        Task {
            await projectViewModel.createProject(
                name: projectName,
                description: projectDescription,
                attachments: documentViewModel.tokens,
                consultants: Array(arrayLiteral: consultantId),
                specialities: Array(arrayLiteral: selectedSpeciality),
                categories: selectedCategories,
                startAt: startAt.dateToTimeString("yyyy-MM-dd h:mm a"),
                duration: duration,
                isVideoType: isVideoType,
                freeSession: freeSession
            )
            
            if let project = projectViewModel.item {
                if project.status != "pending" {
                    onFinish(project, startAt, endAt)
                    onClose()
                } else {
                    createPaymentUrl(project.total, projectId: project.id)
                }
            }
        }
    }
    
    private func createPaymentUrl(_ amount: Double, projectId: Int) {
        Task {
            await walletViewModel.walletDeposit(amount: amount, projectId: projectId)
        }
    }
    
    private func onPaymentDone() {
        if let project = projectViewModel.item {
            onFinish(project, startAt, endAt)
            onClose()
        }
    }
    
    private func onPaymentCancel() {
        //
    }
}
