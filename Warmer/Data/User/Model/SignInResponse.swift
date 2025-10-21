//
//  SignInResponse.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Foundation

struct AuthResponse: Codable {
    let tokens: Tokens?
    let status: StatusBlock?
    let stripe: StripeInfo?
}

struct Tokens: Codable {
    let accessToken: String?
    let refreshToken: String?
    
    enum CodingKeys: String, CodingKey {
        case accessToken = "access_token"
        case refreshToken = "refresh_token"
    }
}

struct StatusBlock: Codable {
    let state: String?
    let steps: Steps?
}

struct Steps: Codable {
    let emailVerification: SimpleComplete?
    let passwordSet: SimpleComplete?
    let termsAndConditionsAccepted: SimpleComplete?
    let infoForAdmin: SimpleComplete?
    let personalInfo: SimpleComplete?
    let verticals: Verticals?
    let billingInfo: SimpleComplete?
    let userRole: String?
    let topics: SimpleComplete?
    let offerings: SimpleComplete?
}

struct SimpleComplete: Codable {
    let complete: Bool?
}

struct Verticals: Codable {
    let complete: [Int]?
    let incomplete: [Int]?
}

struct StripeInfo: Codable {
    let token: String?
}

