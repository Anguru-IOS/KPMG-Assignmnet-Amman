//
//  HomeView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct HomeView: View {
    @Bindable var viewModel: HomeViewModel

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Accounts")
                .task {
                    await viewModel.loadIfNeeded()
                }
                .refreshable {
                    // Pull to refresh always hits the API again, unlike a normal tab switch.
                    await viewModel.load()
                }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .loading:
            ProgressView("Loading accounts...")
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .accessibilityLabel("Loading account summary")

        case .failed(let message):
            ContentUnavailableView {
                Label("Couldn't load accounts", systemImage: "wifi.exclamationmark")
            } description: {
                Text(message)
            } actions: {
                Button("Retry") {
                    Task {
                        await viewModel.load()
                    }
                }
                .buttonStyle(.borderedProminent)
            }

        case .loaded(let customer):
            List {
                Section {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Welcome back,")
                            .foregroundStyle(.secondary)
                        Text(customer.name)
                            .font(.title2.bold())
                        Text("@\(customer.username)")
                            .foregroundStyle(.secondary)
                        Text(customer.email)
                            .font(.subheadline)
                    }
                    .padding(.vertical, 4)
                    .accessibilityElement(children: .combine)
                    .accessibilityLabel("Welcome back, \(customer.name), username \(customer.username), email \(customer.email)")
                }

                Section("Your accounts") {
                    ForEach(customer.accounts) { account in
                        NavigationLink(value: account) {
                            AccountRowView(account: account)
                        }
                    }
                }
            }
            .navigationDestination(for: Account.self) { account in
                AccountDetailView(account: account)
            }
        }
    }
}
