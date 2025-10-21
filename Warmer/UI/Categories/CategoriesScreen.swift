//
//  CategoriesScreen.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//


import SwiftUI

struct CategoriesScreen: View {
    
    @EnvironmentObject var navPath: NavigationState
    @StateObject var viewModel = CategoriesViewModel()
    
    var body: some View {
        CategoriesView(categoriesState: viewModel.categoriesState) { category in
            navPath.routes.append(NavigationDestination.categoryDetails(category))
        }
    }
}

#Preview {
    CategoriesScreen()
}
