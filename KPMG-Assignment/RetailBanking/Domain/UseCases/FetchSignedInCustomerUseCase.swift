//
//  FetchSignedInCustomerUseCase.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

struct FetchSignedInCustomerUseCase {
    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    func execute() async throws -> Customer {
        try await repository.fetchSignedInCustomer()
    }
}
