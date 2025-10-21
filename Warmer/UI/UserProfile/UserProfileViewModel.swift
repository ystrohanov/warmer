//
//  UserProfileViewModel.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Combine
import Foundation

class UserProfileViewModel: ObservableObject {
    private var publishers: Set<AnyCancellable> = []
    @Published private(set) var userState: UserState? = nil
    private let userRepository: UserRepository
    
    init(userRepository: UserRepository = UserRepositoryAccess.shared) {
        self.userRepository = userRepository
        
        userRepository.getUserProfilePublisher()
            .receive(on: DispatchQueue.main)
            .sink { state in
                self.userState = state
                print(state)
            }
            .store(in: &publishers)
        
        self.userRepository.getUser()
    }
}
