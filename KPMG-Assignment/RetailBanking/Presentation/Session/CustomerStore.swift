//
//  CustomerStore.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class CustomerStore {
    var customer: Customer?

    // Shared cache so Home, Profile and tab switches reuse the same API result.
    func save(_ customer: Customer) {
        self.customer = customer
    }

    // Used on logout so the next login does not briefly show the previous customer.
    func clear() {
        customer = nil
    }
}
