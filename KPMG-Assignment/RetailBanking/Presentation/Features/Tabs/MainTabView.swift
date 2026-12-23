//
//  MainTabView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct MainTabView: View {
    let homeViewModel: HomeViewModel
    let profileViewModel: ProfileViewModel

    var body: some View {
        TabView {
            HomeView(viewModel: homeViewModel)
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            PaymentsView()
                .tabItem {
                    Label("Payments", systemImage: "arrow.left.arrow.right")
                }

            CardsView()
                .tabItem {
                    Label("Cards", systemImage: "creditcard")
                }

            ProfileView(viewModel: profileViewModel)
                .tabItem {
                    Label("Profile", systemImage: "person")
                }
        }
    }
}
