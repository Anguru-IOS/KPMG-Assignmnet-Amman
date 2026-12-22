//
//  MockCustomerRepository.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation
@testable import RetailBanking

final class MockCustomerRepository: CustomerRepository {
    var result: Result<Customer, Error>
    private(set) var fetchCount = 0

    init(result: Result<Customer, Error>) {
        self.result = result
    }

    // Counts calls so we can prove tab switches / loadIfNeeded do not hit the API twice.
    func fetchSignedInCustomer() async throws -> Customer {
        fetchCount += 1
        return try result.get()
    }
}
