//
//  CustomerRepository.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

// Home depends on this protocol, not URLSession, so unit tests can return success or failure without network.
protocol CustomerRepository {
    func fetchSignedInCustomer() async throws -> Customer
}
