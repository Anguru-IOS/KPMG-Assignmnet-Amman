//
//  HomeViewModel.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation
import Observation

@MainActor
@Observable
final class HomeViewModel {
    enum ViewState: Equatable {
        case loading
        case loaded(Customer)
        case failed(String)
    }

    private(set) var state: ViewState = .loading

    private let fetchSignedInCustomer: FetchSignedInCustomerUseCase
    private let store: CustomerStore

    init(fetchSignedInCustomer: FetchSignedInCustomerUseCase, store: CustomerStore) {
        self.fetchSignedInCustomer = fetchSignedInCustomer
        self.store = store
    }

    // First visit loads from the API. Later tab switches reuse the cached customer.
    func loadIfNeeded() async {
        if let customer = store.customer {
            state = .loaded(customer)
            return
        }

        await load()
    }

    // Used for first load, pull to refresh, and the Retry button.
    func load() async {
        state = .loading

        do {
            let customer = try await fetchSignedInCustomer.execute()
            store.save(customer)
            state = .loaded(customer)
        } catch {
            let message = (error as? LocalizedError)?.errorDescription
                ?? "Unable to load account summary. Please try again after sometime."
            state = .failed(message)
        }
    }
}
