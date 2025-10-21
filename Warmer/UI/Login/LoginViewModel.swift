//
//  LoginViewModel.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Combine
import Foundation

class LoginViewModel: ObservableObject {

    @Published private(set) var loginState: LoginState? = nil
    private let userRepository: UserRepository
    private var publishers: Set<AnyCancellable> = []
    
    var tokensPersist: Bool {
        TokensHolder.shared.accessToken != nil &&
        TokensHolder.shared.refreshToken != nil
    }
    
    init(userRepository: UserRepository = UserRepositoryAccess.shared) {
        self.userRepository = userRepository
        
        userRepository.loginStatePublisher()
            .receive(on: DispatchQueue.main)
            .sink { state in
                self.loginState = state
                print(state)
            }
            .store(in: &publishers)
        
        restoreSession()
    }
    
    func login(email: String, password: String) {
        userRepository.login(email: email, password: password)
    }
    
    func refreshToken() {
        userRepository.refreshToken(refreshToken: TokensHolder.shared.refreshToken)
    }
    
    func restoreSession() {
        if tokensPersist {
            loginState = .init(isLoggedIn: true, error: nil)
            refreshToken()
        } else {
            loginState = .init(isLoggedIn: false, error: nil)
        }
    }
}
