//
//  AuthRepository.swift
//  RetailBanking
//
//  Created by apple on 22/12/26.
//

// Login is mocked for this assessment, but Domain still talks to a protocol so tests can swap it.
protocol AuthRepository {
    func login(username: String, password: String) async throws
}
