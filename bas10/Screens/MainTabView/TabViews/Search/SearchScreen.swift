import SwiftUI
import SwiftUIRouter
import Pigeon
import Combine

struct SearchScreen: View {
    @StateObject private var specialityViewModel = SpecialityViewModel()
    
    @StateObject var consultants: PaginatedQuery<ConsultantFilter, OneNumericPaginatedQueryKey, [Consultant]> = PigeonNetworkManager.shared.createPaginatedQuery(
        key: QueryKey(value: "search_consultants"),
        endpoint: ConsultantEndpoints.list
    )

    @State private var text: String = ""
    @State private var selectedSpecialities: [Int] = []
    
    @State private var debounceTimer: Timer?
    // @State private var loadedConsultants: [Consultant] = []
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack(alignment: .leading, spacing: 16) {
                TextFieldWithIcon(
                    icon: Image("icon_magnifying_glass"),
                    placeholder: "إبحث عن بستانيّ",
                    iconWidth: 24,
                    iconHeight: 24,
                    padding: 4,
                    radius: 32,
                    text: $text
                )
                .padding(.horizontal, 16)
                
                if selectedSpecialities.isEmpty && (consultants.state.value?.isEmpty ?? true) {
                    SpecialitiesFlexibleStack(items: specialityViewModel.items, selectedSpecialities: $selectedSpecialities)
                        .padding(.horizontal, 16)
                } else {
                    SpecialitiesHorizontalList(items: specialityViewModel.items, selectedSpecialities: $selectedSpecialities)
                        .padding(.leading, 16)
                }
                
                Group {
                    ConsultantVerticalList(
                        items: consultants.state.value ?? [],
                        loadMoreItems: loadMoreConsultants
                    )
                }
                .padding(.horizontal, 16)
                
                if (consultants.state.value ?? []).isEmpty {
                    SearchHistoryList()
                }
            }
        }
        .onAppear {
            Task {
                await specialityViewModel.loadInitialPage()
            }
        }
        .onChange(of: selectedSpecialities) { _ in
            refetchConsultants()
        }
        .onChange(of: text) { newText in
            debounceTimer?.invalidate()
            debounceTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: false) { _ in
                if !newText.isEmpty {
                    refetchConsultants()
                }
            }
        }
        .onReceive(consultants.state.value.publisher) { _ in
            // updateLoadedConsultants()
        }
    }
    
    private func loadMoreConsultants() {
        // consultants.fetchNextPage()
    }
    
//    private func updateLoadedConsultants() {
//        if let newData = consultants.state.value {
//            loadedConsultants = newData
//        }
//    }
    
    private func refetchConsultants() {
        consultants.refetch(request: .init(
            specialities: selectedSpecialities,
            name: text
        ))
        // loadedConsultants = []
    }
}

#Preview {
    SearchScreen()
}
