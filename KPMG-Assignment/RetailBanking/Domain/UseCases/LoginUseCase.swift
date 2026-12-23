//
//  LoginUseCase.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation

struct LoginUseCase {
    private let authRepository: AuthRepository

    init(authRepository: AuthRepository) {
        self.authRepository = authRepository
    }

    // Validates input in Domain, then asks the auth repository to check the mock credentials.
    func execute(username: String, password: String) async throws {
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmedUsername.isEmpty {
            throw AuthError.emptyUsername
        }

        if password.isEmpty {
            throw AuthError.emptyPassword
        }

        try await authRepository.login(username: trimmedUsername, password: password)
    }
}
