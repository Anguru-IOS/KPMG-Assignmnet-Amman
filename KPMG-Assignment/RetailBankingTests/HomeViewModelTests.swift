//
//  HomeViewModelTests.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Testing
@testable import RetailBanking

@MainActor
struct HomeViewModelTests {

    private let sampleCustomer = Customer(
        name: "Leanne Graham",
        username: "Bret",
        email: "Sincere@april.biz",
        accounts: MockAccounts.sample
    )

    @Test("Successful fetch shows the customer and mock accounts")
    func loadSuccessUpdatesState() async {
        let repository = MockCustomerRepository(result: .success(sampleCustomer))
        let store = CustomerStore()
        let viewModel = HomeViewModel(
            fetchSignedInCustomer: FetchSignedInCustomerUseCase(repository: repository),
            store: store
        )

        await viewModel.load()

        #expect(viewModel.state == .loaded(sampleCustomer))
        #expect(store.customer == sampleCustomer)
        #expect(sampleCustomer.accounts.count >= 2)
    }

    @Test("API failure shows the Home error state")
    func loadFailureUpdatesState() async {
        let repository = MockCustomerRepository(result: .failure(CustomerError.unavailable))
        let viewModel = HomeViewModel(
            fetchSignedInCustomer: FetchSignedInCustomerUseCase(repository: repository),
            store: CustomerStore()
        )

        await viewModel.load()

        #expect(viewModel.state == .failed("Unable to load customer details. Please try again."))
    }

    @Test("Cached customer is reused so a second visit does not refetch")
    func loadIfNeededUsesCache() async {
        let repository = MockCustomerRepository(result: .success(sampleCustomer))
        let store = CustomerStore()
        let viewModel = HomeViewModel(
            fetchSignedInCustomer: FetchSignedInCustomerUseCase(repository: repository),
            store: store
        )

        await viewModel.loadIfNeeded()
        await viewModel.loadIfNeeded()

        #expect(repository.fetchCount == 1)
        #expect(viewModel.state == .loaded(sampleCustomer))
    }
}
