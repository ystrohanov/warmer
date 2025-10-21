//
//  CategoriesState.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//

struct CategoriesState: Hashable {
    let categories: [CategoryState]
}

struct CategoryState: Hashable {
    let name: String
    let description: String
    let offerings: [OfferingState]
}

struct OfferingState: Codable, Hashable {
    let felloName: String
    let photoUrl: String?
    let offeringTitle: String
    let offeringStory: String
    let topics: [String]
    let felloRating: Float
    let nextAvailabilityDate: String?
    let organizationName: String?
    
    init(fromOffer offer: Offering) {
        self.felloName = offer.felloName
        self.photoUrl = offer.photoUrl
        self.offeringTitle = offer.offeringTitle
        self.offeringStory = offer.offeringStory
        self.topics = offer.topics
        self.felloRating = offer.felloRating
        self.nextAvailabilityDate = offer.nextAvailabilityDate
        self.organizationName = offer.organizationName
    }
}
