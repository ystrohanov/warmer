//
//  UserRepository.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Combine
import Foundation

class UserRepositoryAccess {
    static let shared: UserRepository = UserRepositoryImpl()
}

protocol UserRepository {
    func loginStatePublisher() -> AnyPublisher<LoginState, Never>
    func getUserProfilePublisher() -> AnyPublisher<UserState?, Never>
    func getUser()
    func login(email: String, password: String)
    func refreshToken(refreshToken: String?)
}

final class UserRepositoryImpl: UserRepository {
    
    private let isLoggedInPublisher = CurrentValueSubject<Bool?, Never>(nil)
    private let loginResponsePublisher = CurrentValueSubject<AuthResponse?, Never>(nil)
    private let loginErrorPublisher = CurrentValueSubject<Error?, Never>(nil)
    
    private let profileResponsePublisher = CurrentValueSubject<ProfileResponse?, Never>(nil)
    
    func loginStatePublisher() -> AnyPublisher<LoginState, Never> {
        Publishers.CombineLatest(
            isLoggedInPublisher,
            loginErrorPublisher
        ).map { loggedIn, loginError in
            
            return LoginState(
                isLoggedIn: loggedIn,
                error: loginError
            )
        }
        .eraseToAnyPublisher()
    }
    
    func getUserProfilePublisher() -> AnyPublisher<UserState?, Never> {
        profileResponsePublisher
            .map { profile in
                var user: UserState? = nil
                if let profile = profile {
                    user = UserState(
                        firstName: profile.personalData?.firstName ?? "--",
                        lastName: profile.personalData?.lastName ?? "--",
                        email: profile.personalData?.email ?? "--",
                        birthDate: profile.personalData?.birthDate ?? "--",
                    )
                }
                
                return user
            }
            .eraseToAnyPublisher()
    }
    
    func login(email: String, password: String) {
        guard let url = URL(string: "https://myfello.info/api/auth/sign-in") else {
            return
        }
        
        let parameters = [
            "email": email,
            "password": password
        ]
        
        APICaller.invoke(from: url, method: "POST", parameters: parameters) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let data):
                let loginResponse = data.decodedOrNil(AuthResponse.self)
                self.loginResponsePublisher.send(loginResponse)
                self.isLoggedInPublisher.send(true)
                
                guard let accessToken = loginResponse?.tokens?.accessToken,
                      let refreshToken = loginResponse?.tokens?.refreshToken
                else { return }
                
                TokensHolder.shared.storeToken(accessToken, ofType: .accessToken)
                TokensHolder.shared.storeToken(refreshToken, ofType: .refreshToken)
            case .failure(let error):
                self.loginErrorPublisher.send(error)
                print(error)
            }
        }
    }
    
    func refreshToken(refreshToken: String?) {
        guard let refreshToken = refreshToken else { return }
        guard let url = URL(string: "https://myfello.info/api/auth/refresh") else { return }
        
        let parameters = [
            "refresh_token": refreshToken
        ]
        
        APICaller.invoke(from: url, method: "POST", parameters: parameters) { result in
            switch result {
                case .success(let data):
                
                let tokensResponse = data.decodedOrNil(Tokens.self)
                
                guard let accessToken = tokensResponse?.accessToken,
                      let refreshToken = tokensResponse?.refreshToken
                else { return }
                
                TokensHolder.shared.storeToken(accessToken, ofType: .accessToken)
                TokensHolder.shared.storeToken(refreshToken, ofType: .refreshToken)
                
                print("token refreshed")
            case .failure(let error):
                print(error)
            }
        }
    }
    
    func getUser() {
        guard let url = URL(string: "https://myfello.info/api/v1/users/me") else {
            return
        }
        
        APICaller.invoke(from: url, accessToken: TokensHolder.shared.accessToken) { [weak self] result in
            guard let self = self else { return }
            
            switch result {
            case .success(let data):
                let profileResponse = data.decodedOrNil(ProfileResponse.self)
                self.profileResponsePublisher.send(profileResponse)
            case .failure(let error):
                print(error)
            }
        }
    }
}
