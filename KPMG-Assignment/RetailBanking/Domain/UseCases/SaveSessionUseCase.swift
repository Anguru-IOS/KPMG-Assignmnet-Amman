//
//  SaveSessionUseCase.swift
//  RetailBanking
//
//  Created by apple on 23/12/26.
//

struct SaveSessionUseCase {
    private let sessionRepository: SessionRepository

    init(sessionRepository: SessionRepository) {
        self.sessionRepository = sessionRepository
    }

    func execute() {
        sessionRepository.markLoggedIn()
    }
}
