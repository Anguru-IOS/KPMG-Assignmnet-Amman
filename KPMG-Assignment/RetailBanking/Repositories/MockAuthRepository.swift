//
//  MockAcMockAuthRepositorycounts.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

struct MockAuthRepository: AuthRepository {
    // Hard-coded assessment credentials. Password is checked in memory and never saved.
    private let validUsername = "testuser"
    private let validPassword = "Password123"

    func login(username: String, password: String) async throws {
        let trimmedUsername = username.trimmingCharacters(in: .whitespacesAndNewlines)

        if trimmedUsername.isEmpty {
            throw AuthError.emptyUsername
        }

        if password.isEmpty {
            throw AuthError.emptyPassword
        }

        guard trimmedUsername == validUsername, password == validPassword else {
            throw AuthError.invalidCredentials
        }
    }
}
