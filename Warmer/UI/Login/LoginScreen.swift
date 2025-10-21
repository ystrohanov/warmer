//
//  LoginScreen.swift
//  Warmer
//
//  Created by Eugene Stroganoff on 10/20/25.
//

import SwiftUI

struct LoginScreen: View {
    
    @StateObject var viewModel = LoginViewModel()
    
    var body: some View {
        LoginView(state: viewModel.loginState) { login, pasword in
            viewModel.login(email: login, password: pasword)
        }
    }
}

struct LoginView: View {
    
    let state: LoginState?
    let onLogin: (String, String) -> Void
    
    enum Field: Hashable {
        case email
        case password
    }
    
    @EnvironmentObject var navPath: NavigationState
    @State private var email = ""
    @State private var password = ""
    @FocusState private var focusField: Field?
    @State private var showValidationError = false
    
    var body: some View {
        if state?.isLoggedIn == true {
            ProgressView().task {
                navPath.routes = NavigationPath([NavigationDestination.userProfile])
            }
        } else {
            VStack {
                VStack(spacing: 16) {
                    VStack {
                        if !email.isEmpty {
                            Text("Email")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(.headline)
                                .transition(.opacity)
                        }
                        TextField("Email", text: $email)
                            .accessibilityIdentifier("emailField")
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        showValidationError && email.isEmpty
                                        ? Color.red.opacity(0.2)
                                        : Color.clear
                                    )
                            )
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                            .focused($focusField, equals: .email)
                            .submitLabel(.next)
                            .onSubmit {
                                focusField = .password
                            }
                    }
                    .animation(.easeInOut(duration: 0.3), value: email.isEmpty)
                    
                    VStack {
                        if !password.isEmpty {
                            Text("Password")
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .font(.headline)
                                .transition(.opacity)
                        }
                        SecureField("Password", text: $password)
                            .accessibilityIdentifier("passwordField")
                            .background(
                                RoundedRectangle(cornerRadius: 8)
                                    .fill(
                                        showValidationError && password.isEmpty
                                        ? Color.red.opacity(0.2)
                                        : Color.clear
                                    )
                            )
                            .focused($focusField, equals: .password)
                            .submitLabel(.go)
                            .onSubmit {
                                login()
                            }
                    }
                    .animation(.easeInOut(duration: 0.3), value: password.isEmpty)
                    
                    Button("Login", action: login)
                        .accessibilityIdentifier("loginButton")
                        .buttonStyle(.borderedProminent)
                }
            }
            .navigationTitle("Login")
            .padding()
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    focusField = .email
                }
            }
            .onChange(of: state?.isLoggedIn) {
                if state?.isLoggedIn == true {
                    navPath.routes.append(NavigationDestination.userProfile)
                }
            }
            
            .animation(.easeInOut, value: showValidationError)
        }
    }
    
    func login() {
        let emailValid = email.isEmpty == false
        let passwordValid = password.isEmpty == false
        showValidationError = emailValid == false || passwordValid == false
        
        guard showValidationError == false else { return }
        
        onLogin(email, password)
    }
}

#Preview {
    LoginView(
        state: LoginState(
            isLoggedIn: nil,
            error: nil
        )
    ) { _, _ in }
        .environmentObject(NavigationState(id: ""))
}
