//
//  CategoriesView.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/21/25.
//

import SwiftUI

struct CategoriesView: View {
    
    var categoriesState: CategoriesState?
    let onSelect: (CategoryState) -> Void
    
    var body: some View {
        VStack {
            if let categories = categoriesState?.categories, !categories.isEmpty {
                List(categories, id: \.self) { category in
                    Button {
                        onSelect(category)
                    } label: {
                        VStack(alignment: .leading) {
                            Text(category.name)
                                .font(.headline)
                            if category.description.isEmpty == false {
                                Text(category.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                    .buttonStyle(.plain)
                }
            } else {
                ProgressView("Loading categories...")
            }
        }
        .navigationTitle("Categories")
    }
}
