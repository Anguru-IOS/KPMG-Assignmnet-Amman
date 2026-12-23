//
//  RestoreSessionUseCase.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

struct RestoreSessionUseCase {
    private let sessionRepository: SessionRepository

    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
    }

    func execute() -> Bool {
        sessionRepository.isLoggedIn
    }
}
