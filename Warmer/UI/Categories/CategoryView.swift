//
//  CategoryView.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//

import SwiftUI

struct CategoryView: View {
    let category: CategoryState
    
    var body: some View {
        List() {
            VStack {
                ForEach(category.offerings, id: \.self) { offering in
                    HStack(spacing: 16) {
                        if let photoUrl = offering.photoUrl,
                           let url = URL(string: photoUrl) {
                            
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipped()
                                    .cornerRadius(8)
                            } placeholder: {
                                ProgressView()
                                    .frame(width: 100, height: 100)
                            }
                        }
                        VStack(alignment: .leading) {
                            Text(offering.felloName)
                                .font(.headline)
                            Text(offering.offeringTitle)
                                .font(.subheadline)
                        }
                        
                        Spacer()
                    }
                    
                    Text(offering.offeringStory)
                        .font(.subheadline)
                        .italic()
                        .foregroundColor(.secondary)
                    
                    Divider()
                }
            }
            .font(.title3)
            .multilineTextAlignment(.leading)
        }
        .navigationTitle(category.name)
    }
}
