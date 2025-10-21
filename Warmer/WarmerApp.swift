//
//  WarmerApp.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import SwiftUI
import Combine

class NavigationState: ObservableObject {
    public var id: String
    
    @Published public var routes: NavigationPath = .init()
    
    public init(id: String) {
        self.id = id
    }
}

enum NavigationDestination: Hashable {
    case userProfile
    case categoryDetails(CategoryState)
}

@main
struct WarmerApp: App {
    var body: some Scene {
        WindowGroup {
            WarmerAppView()
        }
    }
}

struct WarmerAppView: View {
    
    @StateObject private var categoryNavPath = NavigationState(id: "CategoryNav")
    @StateObject private var loginNavPath = NavigationState(id: "LoginNav")
    
    var body: some View {
        TabView {
            NavigationStack(path: $loginNavPath.routes) {
                LoginScreen()
                    .environmentObject(loginNavPath)
                    .navigationDestination(for: NavigationDestination.self) { destination in
                        switch destination {
                        case .userProfile:
                            UserProfileScreen()
                                .navigationBarBackButtonHidden(true)
                        default:
                            EmptyView()
                        }
                    }
            }
            .tabItem {
                Label("Profile", systemImage: "person.circle")
            }
            
            NavigationStack(path: $categoryNavPath.routes) {
                CategoriesScreen()
                    .environmentObject(categoryNavPath)
                    .navigationDestination(for: NavigationDestination.self) { destination in
                        switch destination {
                        case .categoryDetails(let category):
                            CategoryView(category: category)
                        default:
                            EmptyView()
                        }
                    }
            }
            .tabItem {
                Label("Categories", systemImage: "square.grid.2x2")
            }
        }
    }
}

#Preview {
    WarmerAppView()
}
