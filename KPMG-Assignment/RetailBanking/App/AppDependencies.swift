//
//  AppDependencies.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Foundation

// Composition root. Live Data objects are created here and injected inward as Domain use cases.
@MainActor
final class AppDependencies {
    let customerStore: CustomerStore
    let homeViewModel: HomeViewModel
    let restoreSession: RestoreSessionUseCase
    let saveSession: SaveSessionUseCase
    let logout: LogoutUseCase

    private let loginUseCase: LoginUseCase

    init() {
        let customerStore = CustomerStore()
        let sessionRepository = UserDefaultsSessionRepository()
        let authRepository = MockAuthRepository()
        let customerRepository = RemoteCustomerRepository()

        self.customerStore = customerStore
        self.loginUseCase = LoginUseCase(authRepository: authRepository)
        self.restoreSession = RestoreSessionUseCase(sessionRepository: sessionRepository)
        self.saveSession = SaveSessionUseCase(sessionRepository: sessionRepository)
        self.logout = LogoutUseCase(sessionRepository: sessionRepository)
        // Created once so switching tabs does not rebuild Home or fire another request.
        self.homeViewModel = HomeViewModel(
            fetchSignedInCustomer: FetchSignedInCustomerUseCase(repository: customerRepository),
            store: customerStore
        )
    }

    // LoginViewModel is created with a success callback from the root flow.
    func makeLoginViewModel(onSuccess: @escaping () -> Void) -> LoginViewModel {
        LoginViewModel(loginUseCase: loginUseCase, onSuccess: onSuccess)
    }

    func makeProfileViewModel(onLogout: @escaping () -> Void) -> ProfileViewModel {
        ProfileViewModel(customerStore: customerStore, onLogout: onLogout)
    }
}
