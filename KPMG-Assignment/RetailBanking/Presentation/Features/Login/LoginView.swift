//
//  LoginView.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import SwiftUI

struct LoginView: View {
    @Bindable var viewModel: LoginViewModel

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Username", text: $viewModel.username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .textContentType(.username)
                        .accessibilityLabel("Username")

                    SecureField("Password", text: $viewModel.password)
                        .textContentType(.password)
                        .accessibilityLabel("Password")
                } header: {
                    Text("Sign in to Private Bank")
                } footer: {
                    Text("Use testuser / Password123 for this demo.")
                }

                if let errorMessage = viewModel.errorMessage {
                    Section {
                        Text(errorMessage)
                            .foregroundStyle(.red)
                            .accessibilityLabel("Login error. \(errorMessage)")
                    }
                }

                Section {
                    Button {
                        Task {
                            await viewModel.login()
                        }
                    } label: {
                        HStack {
                            Spacer()
                            if viewModel.isLoading {
                                ProgressView()
                            } else {
                                Text("Login")
                                    .fontWeight(.semibold)
                            }
                            Spacer()
                        }
                    }
                    .disabled(viewModel.isLoading)
                    .accessibilityLabel("Login")
                }
            }
            .navigationTitle("Login")
        }
    }
}
