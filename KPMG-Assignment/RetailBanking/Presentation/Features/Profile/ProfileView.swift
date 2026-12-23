//
//  ProfileView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct ProfileView: View {
    @Bindable var viewModel: ProfileViewModel

    var body: some View {
        NavigationStack {
            List {
                if let customer = viewModel.customer {
                    Section("Customer") {
                        LabeledContent("Name", value: customer.name)
                        LabeledContent("Username", value: customer.username)
                        LabeledContent("Email", value: customer.email)
                    }
                } else {
                    Section {
                        Text("Customer details will appear after Home finishes loading.")
                            .foregroundStyle(.secondary)
                    }
                }

                Section {
                    Button("Log out", role: .destructive, action: viewModel.logout)
                        .accessibilityLabel("Log out")
                }
            }
            .navigationTitle("Profile")
        }
    }
}
