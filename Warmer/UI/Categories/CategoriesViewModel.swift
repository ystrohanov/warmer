//
//  CategoriesViewModel.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Foundation
import Combine

class CategoriesViewModel: ObservableObject {
    private var publishers: Set<AnyCancellable> = []
    @Published private(set) var categoriesState: CategoriesState? = nil
    private let categoriesRepository: CategoriesRepository
    
    init(categoriesRepository: CategoriesRepository = CategoriesRepositoryAccess.shared) {
        self.categoriesRepository = categoriesRepository
        
        categoriesRepository.categoriesStatePublisher()
            .receive(on: DispatchQueue.main)
            .sink { state in
                self.categoriesState = state
                print(state)
            }
            .store(in: &publishers)
        
        getCategories()
    }
    
    func getCategories() {
        categoriesRepository.getCategories()
    }
}
