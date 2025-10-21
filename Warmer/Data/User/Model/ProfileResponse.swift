//
//  ProfileResponse.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import Foundation

struct ProfileResponse: Codable {
    let personalData: PersonalData?
    let status: StatusBlock?
    let areNewTermsAndConditionsAccepted: Bool?
    let welcomePromoCode: WelcomePromoCode?
    
    enum CodingKeys: String, CodingKey {
        case personalData = "personal_data"
        case status
        case areNewTermsAndConditionsAccepted = "are_new_terms_and_conditions_accepted"
        case welcomePromoCode = "welcome_promo_code"
    }
}

struct PersonalData: Codable {
    let id: Int?
    let profileId: Int?
    let email: String?
    let group: String?
    let status: StatusDetails?
    let isStatusConfirmed: Bool?
    let isEmailVerified: Bool?
    let newEmail: String?
    let ssoType: String?
    let termsAndConditionsAccepted: String?
    let criminalOffences: [String]?
    let firstName: String?
    let lastName: String?
    let phoneNumber: String?
    let birthDate: String?
    let street: String?
    let unit: String?
    let city: String?
    let state: String?
    let zipCode: String?
    let instagramLink: String?
    let facebookLink: String?
    let linkedinLink: String?
    let tiktokLink: String?
    let gender: String?
    let languages: [String]?
    let nationality: [String]?
    let selfDescription: String?
    let personalityStyle: [String]?
    let expectations: String?
    let isPhoneNumberSkipped: Bool?
    let profilePictureUrl: String?
    let organizationId: Int?
    let organizationName: String?
    let organizationCoverage: String?
    let referralUserProfileId: Int?
    let referralUserShortname: String?
    let referralUserPhotoUrl: String?
    
    enum CodingKeys: String, CodingKey {
        case id
        case profileId = "profile_id"
        case email
        case group
        case status
        case isStatusConfirmed = "is_status_confirmed"
        case isEmailVerified = "is_email_verified"
        case newEmail = "new_email"
        case ssoType = "sso_type"
        case termsAndConditionsAccepted = "terms_and_conditions_accepted"
        case criminalOffences = "criminal_offences"
        case firstName = "first_name"
        case lastName = "last_name"
        case phoneNumber = "phone_number"
        case birthDate = "birth_date"
        case street
        case unit
        case city
        case state
        case zipCode = "zip_code"
        case instagramLink = "instagram_link"
        case facebookLink = "facebook_link"
        case linkedinLink = "linkedin_link"
        case tiktokLink = "tiktok_link"
        case gender
        case languages
        case nationality
        case selfDescription = "self_description"
        case personalityStyle = "personality_style"
        case expectations
        case isPhoneNumberSkipped = "is_phone_number_skipped"
        case profilePictureUrl = "profile_picture_url"
        case organizationId = "organization_id"
        case organizationName = "organization_name"
        case organizationCoverage = "organization_coverage"
        case referralUserProfileId = "referral_user_profile_id"
        case referralUserShortname = "referral_user_shortname"
        case referralUserPhotoUrl = "referral_user_photo_url"
    }
}

struct StatusDetails: Codable {
    let currentStatus: String?
    let previousStatus: String?
    
    enum CodingKeys: String, CodingKey {
        case currentStatus = "current_status"
        case previousStatus = "previous_status"
    }
}

struct WelcomePromoCode: Codable {
    let fromModel: Bool?
    let ignoreConversion: Bool?
    let code: String?
    let value: String?
    let startDate: String?
    let endDate: String?
    let id: Int?
    let type: String?
    
    enum CodingKeys: String, CodingKey {
        case fromModel = "from_model"
        case ignoreConversion = "ignore_conversion"
        case code
        case value
        case startDate = "start_date"
        case endDate = "end_date"
        case id
        case type
    }
}
