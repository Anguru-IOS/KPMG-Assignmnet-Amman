//
//  ProfileViewModel.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class ProfileViewModel {
    private let customerStore: CustomerStore
    private let onLogout: () -> Void

    init(customerStore: CustomerStore, onLogout: @escaping () -> Void) {
        self.customerStore = customerStore
        self.onLogout = onLogout
    }

    var customer: Customer? {
        customerStore.customer
    }

    func logout() {
        onLogout()
    }
}
