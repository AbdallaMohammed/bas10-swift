import SwiftUI
import Pigeon

struct HomeScreen: View {    
    @StateObject private var specialityViewModel = SpecialityViewModel()
    @StateObject private var categoryViewModel = CategoryViewModel()
    
    @StateObject var consultants: PaginatedQuery<ConsultantFilter, OneNumericPaginatedQueryKey, [Consultant]> = PigeonNetworkManager.shared.createPaginatedQuery(
        key: QueryKey(value: "home_consultants"),
        endpoint: ConsultantEndpoints.list
    )
    
    @State private var selectedSpeciality: Int?
    @State private var selectedCategories: [Int] = []
    @State private var selectedDate: Date = Date()
    
    @State private var loadedConsultants: [Consultant] = []
    
    var body: some View {
        VStack {
            ScrollView(showsIndicators: false) {
                Header().padding(.top, 4)
                
                SpecialitiesList(
                    items: specialityViewModel.items,
                    selectedSpeciality: $selectedSpeciality
                )
                .padding(.leading, 8)
                .padding(.bottom, 8)
                
                if !categoryViewModel.items.isEmpty && selectedSpeciality != nil {
                    CategoriesList(
                        items: categoryViewModel.items,
                        selectedCategories: $selectedCategories
                    )
                    .padding(.leading, 16)
                    .padding(.bottom, 12)
                }
                
                HomeCalendar(date: $selectedDate)
                
                Group {
                    if !loadedConsultants.isEmpty {
                        if selectedCategories.isEmpty {
                            ConsultantsGridList(
                                items: loadedConsultants,
                                loadMoreItems: loadMoreConsultants
                            )
                        } else {
                            ConsultantVerticalList(
                                items: loadedConsultants,
                                loadMoreItems: loadMoreConsultants
                            )
                        }
                    } else {
                        ProgressView()
                    }
                }
                .padding(.horizontal, 16)
            }
        }
        .onAppear {
            consultants.refetch(request: .init())
            
            Task {
                await specialityViewModel.loadInitialPage()
            }
        }
        .onDisappear {
            selectedCategories = []
            selectedSpeciality = nil
            selectedDate = Date.now
        }
        .onChange(of: selectedSpeciality) { _ in
            Task {
                await categoryViewModel.fetchCategories(specialities: [selectedSpeciality ?? 0])
            }
            refetchConsultantsWithoutDate()
        }
        .onChange(of: selectedCategories) { _ in
            refetchConsultantsWithoutDate()
        }
        .onChange(of: selectedDate) { _ in
            refetchConsultants()
        }
        .onReceive(consultants.state.value.publisher) { _ in
            updateLoadedConsultants()
        }
    }
    
    private func loadMoreConsultants() {
        if loadedConsultants.count == 0 {
            return
        }
        consultants.fetchNextPage()
    }
    
    private func updateLoadedConsultants() {
        if let newData = consultants.state.value {
            loadedConsultants = newData
        }
    }
    
    private func refetchConsultants() {
        consultants.refetch(request: .init(
            specialityId: selectedSpeciality,
            categoryIds: selectedCategories,
            date: selectedDate.dateToTimeString("yyyy-MM-dd")
        ))
        loadedConsultants = []
    }
    
    private func refetchConsultantsWithoutDate() {
        consultants.refetch(request: .init(
            specialityId: selectedSpeciality,
            categoryIds: selectedCategories
        ))
        loadedConsultants = []
    }
}

#Preview {
    HomeScreen()
}
