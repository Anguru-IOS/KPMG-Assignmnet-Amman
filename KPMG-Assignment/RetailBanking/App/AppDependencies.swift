//
//  AppDependencies.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

// Wires live objects in one place. Views receive what they need instead of creating network code themselves.
@MainActor
final class AppDependencies {
    let sessionStore: SessionStore
    let customerStore: CustomerStore
    let homeViewModel: HomeViewModel

    private let authRepository: AuthRepository

    init() {
        let customerStore = CustomerStore()

        self.sessionStore = SessionStore()
        self.customerStore = customerStore
        self.authRepository = MockAuthRepository()
        // Created once so switching tabs does not rebuild Home or fire another request.
        self.homeViewModel = HomeViewModel(
            repository: RemoteCustomerRepository(),
            store: customerStore
        )
    }

    // LoginViewModel is created with a success callback from the root flow.
    func makeLoginViewModel(onSuccess: @escaping () -> Void) -> LoginViewModel {
        LoginViewModel(authRepository: authRepository, onSuccess: onSuccess)
    }
}
