//
//  UserProfileScreen.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import SwiftUI

struct UserProfileScreen: View {
    
    @StateObject var viewModel = UserProfileViewModel()
    
    var body: some View {
        UserProfileView(state: viewModel.userState)
    }
}

struct UserProfileView: View {
    
    let state: UserState?
    
    var body: some View {
        if let state = state {
            VStack {
                Text("User Profile")
                    .accessibilityIdentifier("userProfileTitle")
                List {
                    HStack {
                        Text("First Name")
                        Spacer()
                        Text(state.firstName)
                    }
                    
                    HStack {
                        Text("Last Name")
                        Spacer()
                        Text(state.lastName)
                    }
                    
                    HStack {
                        Text("email")
                        Spacer()
                        Text(state.email)
                    }
                    
                    HStack {
                        Text("Birth Date")
                        Spacer()
                        Text(state.birthDate)
                    }
                }
            }
        } else {
            ProgressView()
        }
    }
}


#Preview {
    UserProfileView(state: UserState(firstName: "First", lastName: "Last", email: "first.last@gmail.com", birthDate: "12/12/12"))
}
