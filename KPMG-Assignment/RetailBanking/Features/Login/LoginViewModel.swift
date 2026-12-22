//
//  LoginViewModel.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class LoginViewModel {
    var username = ""
    var password = ""
    var errorMessage: String?
    var isLoading = false

    private let authRepository: AuthRepository
    private let onSuccess: () -> Void

    init(authRepository: AuthRepository, onSuccess: @escaping () -> Void) {
        self.authRepository = authRepository
        self.onSuccess = onSuccess
    }

    // Validates input, runs the mock login, then either navigates or shows a clear error.
    func login() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            try await authRepository.login(username: username, password: password)
            onSuccess()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
