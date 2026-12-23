//
//  RootView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

enum AppRoute: Equatable {
    case splash
    case login
    case home
}

struct RootView: View {
    let dependencies: AppDependencies
    @State private var route: AppRoute = .splash
    @State private var loginViewModel: LoginViewModel?
    @State private var profileViewModel: ProfileViewModel?

    var body: some View {
        Group {
            switch route {
            case .splash:
                SplashView()
                    .task {
                        // No timer here. Once the first screen is up we just check the mock session.
                        startApp()
                    }
            case .login:
                if let loginViewModel {
                    LoginView(viewModel: loginViewModel)
                }
            case .home:
                if let profileViewModel {
                    MainTabView(
                        homeViewModel: dependencies.homeViewModel,
                        profileViewModel: profileViewModel
                    )
                }
            }
        }
        .animation(.easeInOut(duration: 0.25), value: route)
    }

    // Decides the first real screen after launch: Login, or Home if a mock session is already stored.
    private func startApp() {
        if dependencies.restoreSession.execute() {
            showHome()
        } else {
            showLogin()
        }
    }

    // Keep one LoginViewModel so typing is not wiped if the root view refreshes.
    private func showLogin() {
        loginViewModel = dependencies.makeLoginViewModel(onSuccess: handleLoginSuccess)
        profileViewModel = nil
        route = .login
    }

    private func showHome() {
        profileViewModel = dependencies.makeProfileViewModel(onLogout: handleLogout)
        route = .home
    }

    private func handleLoginSuccess() {
        dependencies.saveSession.execute()
        showHome()
    }

    private func handleLogout() {
        dependencies.logout.execute()
        dependencies.customerStore.clear()
        showLogin()
    }
}
