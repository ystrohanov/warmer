//
//  CategoriesRepository.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//

import Combine
import Foundation

class CategoriesRepositoryAccess {
    static let shared: CategoriesRepository = CategoriesRepositoryImpl()
}

protocol CategoriesRepository {
    func categoriesStatePublisher() -> AnyPublisher<CategoriesState?, Never>
    func getCategories()
}

class CategoriesRepositoryImpl: CategoriesRepository {
    
    private let categoriesResponsePublisher = CurrentValueSubject<[Category]?, Never>(nil)
    private let categoriesErrorPublisher = CurrentValueSubject<String?, Never>(nil)
    
    func categoriesStatePublisher() -> AnyPublisher<CategoriesState?, Never> {
        Publishers.CombineLatest(
            categoriesResponsePublisher,
            categoriesErrorPublisher
        ).map { categories, error in
            return CategoriesState(
                categories: categories?.map {
                    CategoryState(
                        name: $0.name,
                        description: $0.description ?? "",
                        offerings: $0.offerings.map {
                            OfferingState(fromOffer: $0)
                        }
                    )
                } ?? []
            )
        }
        .eraseToAnyPublisher()
    }
    
    func getCategories() {
        guard let url = URL(string: "https://myfello.info/api/v1/browse/categories") else {
            return
        }
        
        let token = TokensHolder.shared.accessToken
        
        APICaller.invoke(from: url, accessToken: token) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let data):
                let categoriesResponse = data.decodedOrNil(CategoriesResponse.self)
                self.categoriesResponsePublisher.send(categoriesResponse?.categories)
            case .failure(let error):
                print(error)
            }
        }
    }
}
