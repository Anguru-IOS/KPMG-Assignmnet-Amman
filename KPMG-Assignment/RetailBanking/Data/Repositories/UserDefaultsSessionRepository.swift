//
//  UserDefaultsSessionRepository.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation

final class UserDefaultsSessionRepository: SessionRepository {
    private let defaults: UserDefaults
    private let sessionKey = "privateBank.isLoggedIn"

    private(set) var isLoggedIn: Bool

    init(defaults: UserDefaults = .standard) {
        self.defaults = defaults
        // Restore the mock session flag only. Username/password are never written to disk.
        self.isLoggedIn = defaults.bool(forKey: sessionKey)
    }

    // Called after a successful mock login so a relaunch can skip the login form.
    func markLoggedIn() {
        isLoggedIn = true
        defaults.set(true, forKey: sessionKey)
    }

    // Clears the mock session and sends the user back to Login.
    func logout() {
        isLoggedIn = false
        defaults.set(false, forKey: sessionKey)
    }
}
