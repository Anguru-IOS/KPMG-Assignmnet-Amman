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

    private let loginUseCase: LoginUseCase
    private let onSuccess: () -> Void

    init(loginUseCase: LoginUseCase, onSuccess: @escaping () -> Void) {
        self.loginUseCase = loginUseCase
        self.onSuccess = onSuccess
    }

    // Validates input, runs the mock login, then either navigates or shows a clear error.
    func login() async {
        errorMessage = nil
        isLoading = true
        defer { isLoading = false }

        do {
            try await loginUseCase.execute(username: username, password: password)
            onSuccess()
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
