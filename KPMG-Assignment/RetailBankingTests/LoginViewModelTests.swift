//
//  LoginViewModelTests.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

import Testing
@testable import RetailBanking

@MainActor
struct LoginViewModelTests {

    @Test("Valid mock credentials log the user in")
    func validCredentialsSucceed() async {
        var didLogin = false
        let viewModel = LoginViewModel(
            loginUseCase: LoginUseCase(authRepository: MockAuthRepository()),
            onSuccess: { didLogin = true }
        )
        viewModel.username = "testuser"
        viewModel.password = "Password123"

        await viewModel.login()

        #expect(didLogin)
        #expect(viewModel.errorMessage == nil)
    }

    @Test("Wrong password shows an invalid credentials error")
    func invalidCredentialsShowError() async {
        var didLogin = false
        let viewModel = LoginViewModel(
            loginUseCase: LoginUseCase(authRepository: MockAuthRepository()),
            onSuccess: { didLogin = true }
        )
        viewModel.username = "testuser"
        viewModel.password = "wrong-password"

        await viewModel.login()

        #expect(didLogin == false)
        #expect(viewModel.errorMessage == "Invalid username or password.")
    }

    @Test("Empty username is rejected before login")
    func emptyUsernameShowsValidationError() async {
        let viewModel = LoginViewModel(
            loginUseCase: LoginUseCase(authRepository: MockAuthRepository()),
            onSuccess: {}
        )
        viewModel.username = "   "
        viewModel.password = "Password123"

        await viewModel.login()

        #expect(viewModel.errorMessage == "Please enter your username.")
    }

    @Test("Empty password is rejected before login")
    func emptyPasswordShowsValidationError() async {
        let viewModel = LoginViewModel(
            loginUseCase: LoginUseCase(authRepository: MockAuthRepository()),
            onSuccess: {}
        )
        viewModel.username = "testuser"
        viewModel.password = ""

        await viewModel.login()

        #expect(viewModel.errorMessage == "Please enter your password.")
    }
}
