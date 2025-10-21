//
//  CategoriesResponse.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//


import Foundation

struct CategoriesResponse: Codable {
    public var categories: [Category]
    
    enum CodingKeys: String, CodingKey {
        case categories = "items"
    }
}

struct Category: Codable {
    let id: Int
    let name: String
    let description: String?
    let offerings: [Offering]

    enum CodingKeys: String, CodingKey {
        case id
        case name
        case description
        case offerings
    }
}

struct Offering: Codable {
    let id: Int
    let felloUserProfileId: Int
    let felloName: String
    let photoUrl: String?
    let offeringTitle: String
    let offeringStory: String
    let topics: [String]
    let felloRating: Float
    let nextAvailabilityDate: String?
    let organizationName: String?

    enum CodingKeys: String, CodingKey {
        case id
        case felloUserProfileId = "fello_user_profile_id"
        case felloName = "fello_name"
        case photoUrl = "photo_url"
        case offeringTitle = "offering_title"
        case offeringStory = "offering_story"
        case topics
        case felloRating = "fello_rating"
        case nextAvailabilityDate = "next_availability_date"
        case organizationName = "organization_name"
    }
}
