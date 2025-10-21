//
//  TokensHolder.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//

import Foundation

class TokensHolder {
    
    enum Types: String {
        case accessToken
        case refreshToken
    }

    static var shared: TokensHolder = TokensHolder()
    
    var accessToken: String?
    var refreshToken: String?
    
    init() {
        if ProcessInfo.processInfo.arguments.contains("-UITest_Logout") {
            // ui test purpose
            KeychainHelper.delete(key: Types.accessToken.rawValue)
            KeychainHelper.delete(key: Types.refreshToken.rawValue)
            return
        }
        self.accessToken = KeychainHelper.read(key: Types.accessToken.rawValue)
        self.refreshToken = KeychainHelper.read(key: Types.refreshToken.rawValue)
    }
    
    func storeToken(_ token: String, ofType type: Types) {
        switch type {
        case .accessToken:
            self.accessToken = token
            KeychainHelper.save(token, key: Types.accessToken.rawValue)
            
        case .refreshToken:
            self.refreshToken = token
            KeychainHelper.save(token, key: Types.refreshToken.rawValue)
        }
    }
}
